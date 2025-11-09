module ProductsHelper
  def product_image_path(product)
    if product.name.downcase.include?('mouse')
      'mouse-generic.jpg'
    elsif product.name.downcase.include?('teclado')
      'keyboard-generic.jpg'
    elsif product.name.downcase.include?('monitor')
      'monitor-generic.jpg'
    elsif product.name.downcase.include?('parlante') || product.name.downcase.include?('sony')
      'speakers-generic.jpg'
    else
      'default-product.jpg'
    end
  end
end