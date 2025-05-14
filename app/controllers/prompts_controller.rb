require "openai"
class PromptsController < ApplicationController
  def new
    @prompt = Prompt.new
    @prompts = Prompt.order(created_at: :desc)
  end

  def create
    client = OpenAI::Client
    response = client.chat(parameters: {
      model: "gpt-4o-mini",
      messages: [{role: "user", content: params[:question]}]
    })
    @prompt = Prompt.new(prompt_params)
    @prompt.answer = response["choices"][0]["message"]["content"]
    if @prompt.save
      redirect_to new_prompt_path
    else
      render :new
    end
  end

  private
  def prompt_params
    params.require(:prompt).permit(:question, :answer)
  end
end
