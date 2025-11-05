class IncidentsController < ApplicationController
  before_action :set_incident, only: [:show, :edit, :update, :destroy, :acknowledge, :resolve]
  
  # GET /incidents
  def index
    @incidents = Incident.includes(:driver).recent
    
    # Apply filters if present
    @incidents = @incidents.by_severity(params[:severity]) if params[:severity].present?
    @incidents = @incidents.by_status(params[:status]) if params[:status].present?
    
    # Pagination (25 per page)
    @incidents = @incidents.limit(25)
  end
  
  # GET /incidents/:id
  def show
    # @incident is set by before_action
  end
  
  # GET /incidents/new
  def new
    @incident = Incident.new
    @drivers = Driver.all
  end
  
  # POST /incidents
  def create
    @incident = Incident.new(incident_params)
    
    if @incident.save
      redirect_to @incident, notice: 'Incident was successfully created.'
    else
      @drivers = Driver.all
      render :new, status: :unprocessable_entity
    end
  end
  
  # GET /incidents/:id/edit
  def edit
    @drivers = Driver.all
  end
  
  # PATCH/PUT /incidents/:id
  def update
    if @incident.update(incident_params)
      redirect_to @incident, notice: 'Incident was successfully updated.'
    else
      @drivers = Driver.all
      render :edit, status: :unprocessable_entity
    end
  end
  
  # DELETE /incidents/:id
  def destroy
    @incident.destroy
    redirect_to incidents_url, notice: 'Incident was successfully deleted.'
  end
  
  # PATCH /incidents/:id/acknowledge
  def acknowledge
    if @incident.acknowledge!
      respond_to do |format|
        format.html { redirect_to @incident, notice: 'Incident acknowledged.' }
        format.json { render json: @incident }
      end
    else
      respond_to do |format|
        format.html { redirect_to @incident, alert: 'Cannot acknowledge this incident.' }
        format.json { render json: { error: 'Cannot acknowledge' }, status: :unprocessable_entity }
      end
    end
  end
  
  # PATCH /incidents/:id/resolve
  def resolve
    if @incident.resolve!
      respond_to do |format|
        format.html { redirect_to @incident, notice: 'Incident resolved.' }
        format.json { render json: @incident }
      end
    else
      respond_to do |format|
        format.html { redirect_to @incident, alert: 'Cannot resolve this incident.' }
        format.json { render json: { error: 'Cannot resolve' }, status: :unprocessable_entity }
      end
    end
  end
  
  # GET /incidents/map
  def map
    @incidents = Incident.includes(:driver).all
  end
  
  private
  
  # Use callbacks to share common setup
  def set_incident
    @incident = Incident.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to incidents_url, alert: 'Incident not found.'
  end
  
  # Only allow trusted parameters (like @Valid in Spring)
  def incident_params
    params.require(:incident).permit(
      :driver_id,
      :incident_type,
      :severity,
      :status,
      :location_lat,
      :location_lng,
      :description
    )
  end
end