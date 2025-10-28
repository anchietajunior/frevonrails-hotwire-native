class PostMessageJob < ApplicationJob
  def perform(post_id)
    post = Post.find(post_id)

    puts "Recebi o meu post, vou envia-lo pra onde eu quiser. E o post é: #{post.title}"
  end
end
