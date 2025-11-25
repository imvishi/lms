module Reco
  class CourseApi
    def self.create_course(course_data)
      json_body = JSON.generate(course_data) 
      response = RecoClient.connection.post("/internal/courses", json_body)
      RecoClient.handle_response(response)
    end

    def self.update_course(course_data, course_id)
      json_body = JSON.generate(course_data) 
      response = RecoClient.connection.put("/internal/courses/#{course_id}", json_body)
      RecoClient.handle_response(response)
    end

    def self.delete_course(course_id)
      response = RecoClient.connection.delete("/internal/courses/#{course_id}")
      RecoClient.handle_response(response)
    end

    def self.enroll_to_course(course_id, user_id)
      json_body = JSON.generate({user_id: user_id}) 
      response = RecoClient.connection.post("/internal/courses/#{course_id}/enroll", json_body)
      RecoClient.handle_response(response)
    end
  end
end
