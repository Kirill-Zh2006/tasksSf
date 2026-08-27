import { LightningElement, wire } from 'lwc';
import getTasks from '@salesforce/apex/TaskController.getTasks';
import markDone from '@salesforce/apex/TaskController.markDone';
import { refreshApex } from '@salesforce/apex';

export default class TaskList extends LightningElement {
    tasks =[];
    errorMessage;
    wiredTasksResult;
    @wire(getTasks)
    wiredTasks(result) {
        if (result.data) {
            this.tasks = result.data;
            this.errorMessage = undefined;
        } else if (result.error) {
            this.tasks = [];
            this.errorMessage = this.extractErrorMessage(result.error);
        }
    }
 
    handleMarkDone(event) {
        const taskId = event.target.dataset.id;
        markDone({ taskId })
            .then(() => {
                return refreshApex(this.wiredTasksResult);
            })
            .catch((error) => {
                this.errorMessage = this.extractErrorMessage(error);
            });
    }

    get hasTasks() {
        return this.tasks && this.tasks.length > 0;
    }   

    extractErrorMessage(error) {
        return (error && error.body && error.body.message) || 'Something went wrong.';
    }
}