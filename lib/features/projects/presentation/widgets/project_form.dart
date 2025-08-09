import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sempiterno_test/shared/error_snackbard.dart';
import 'package:sempiterno_test/shared/loading_no_dismissible_indicator.dart';
import 'package:sempiterno_test/shared/navigations.dart';
import 'package:sempiterno_test/shared/success_snackbar.dart';
import '../../domain/entities/project_entity.dart';
import '../cubit/projects_cubit.dart';
import '../cubit/projects_state.dart';
import '../pages/create_task_page.dart';

class ProjectForm extends StatefulWidget {
  final String userId;
  final Function(ProjectEntity) onProjectCreated;

  const ProjectForm({
    super.key,
    required this.userId,
    required this.onProjectCreated,
  });

  @override
  State<ProjectForm> createState() => _ProjectFormState();
}

class _ProjectFormState extends State<ProjectForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final project = ProjectEntity(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        createdAt: DateTime.now(),
        userId: widget.userId,
      );

      context.read<ProjectsCubit>().createProject(project);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProjectsCubit, ProjectsState>(
      listener: (context, state) {
        if (state is ProjectsLoading) {
          showNoDismissibleDialogIndicator(context);
        }
        if (state is ProjectsLoaded) {
          pop(context);
          final newProject = state.projects.last;

          showSuccessSnackBar(
            context,
            'Project "${newProject.title}" created successfully!',
          );
          navigationPush(
            context,
            CreateTaskPage(project: newProject, userId: widget.userId),
          );
          widget.onProjectCreated(newProject);
        }
        if (state is ProjectsError) {
          pop(context);
          showErrorSnackBar(context, state.message);
        }
      },
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // Project Title
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Título del Proyecto',
                prefixIcon: const Icon(Icons.title),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Por favor ingresa un título para el proyecto';
                }
                if (value.length < 3) {
                  return 'El título debe tener al menos 3 caracteres';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Project Description
            TextFormField(
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: 'Descripción',
                prefixIcon: const Icon(Icons.description),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Por favor ingresa una descripción para el proyecto';
                }
                if (value.length < 10) {
                  return 'La descripción debe tener al menos 10 caracteres';
                }
                return null;
              },
            ),
            const SizedBox(height: 32),

            // Submit Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: const Text(
                  'Crear Proyecto',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
