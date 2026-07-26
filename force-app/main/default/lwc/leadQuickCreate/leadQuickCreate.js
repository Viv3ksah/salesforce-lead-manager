import { LightningElement, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import createLead from '@salesforce/apex/LeadController.createLead';

export default class LeadQuickCreate extends LightningElement {
    @track firstName = '';
    @track lastName = '';
    @track company = '';
    @track email = '';
    @track phone = '';
    @track source = 'Web';
    isSaving = false;

    get sourceOptions() {
        return [
            { label: 'Web', value: 'Web' },
            { label: 'Phone Inquiry', value: 'Phone Inquiry' },
            { label: 'Partner Referral', value: 'Partner Referral' },
            { label: 'Other', value: 'Other' }
        ];
    }

    handleChange(event) {
        const field = event.target.dataset.field;
        this[field] = event.target.value;
    }

    async handleSave() {
        this.isSaving = true;
        try {
            const leadId = await createLead({
                firstName: this.firstName,
                lastName: this.lastName,
                company: this.company,
                email: this.email,
                phone: this.phone,
                source: this.source
            });

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: `Lead created: ${leadId}`,
                    variant: 'success'
                })
            );
            this.resetForm();
        } catch (error) {
            const message = error?.body?.message || error.message || 'Unable to create lead';
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error',
                    message,
                    variant: 'error'
                })
            );
        } finally {
            this.isSaving = false;
        }
    }

    resetForm() {
        this.firstName = '';
        this.lastName = '';
        this.company = '';
        this.email = '';
        this.phone = '';
        this.source = 'Web';
    }
}
