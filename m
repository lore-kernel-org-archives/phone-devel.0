Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937000;
	b=S+G6yXSytdYHeYgHDWZ+aBUqvAbQtxp2j+431UOVTLO5rDOJWkQduHlUtOKr62s8jo8r
	 qqlrrDnyIWhvRBXMfjloNtZOEm20UstybBeD/Ad9GfTtqksnfLWd+stG/xtq+ZLG4oMPm
	 T1IlZEh3bAunWx1rOVEB0xBtQdt/4u8Ku5WjJTmwWrAHDzPwZ2vSp4iJ4mDD09ZjzJSwq
	 qmAMQMG1XLT19Nlu93HfcUMGAqTQDA30nDLdeJod52BAPNbfkIuTmoanG3JGEdf2kH7VO
	 xmPb4QxKj3PRV0DDhcF4g45fxnBVwbhv1f+fFFh8MK+M/IXcJeeYVYQt7dE1ndbyVww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937000;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3JgWVurC+KOGxBrkWlEKr3S7txBaesLoXar1eU4+Z74=;
	b=dchaZ3YCT1pxlXF+tct1YUillJurnZdwQHlG0gQYPXV1dJIt0NnyhQrueJHzcaOtEYI6
	 BY9dM1pYQFw/EGdk4XqvFKXV9Vs1vGGPoVQP7d6YBjmpuP16zqLtftikQNBwN4flTQc55
	 7LS5C75BxxXvpm6tmqMej4iZSLsWV/ZDHEbr69XPFLMpfkoU3Ps4m5cqazv0jYqP2O2Cd
	 CliCfSm2lsV46neFgq0qCilxbpKQT8xQrngbensw3e10fYcOBKWqqIyQg9rqQv7cKtY+R
	 rhkHXZ+jgZzix+cb2lPYCZG9J4RoTmbuQWVV8dMs2ULVLjlZjgjEiKOAaz+7zAQa7xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdfyZezy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868E6606A683;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdfyZezy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75531F000DE;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=3JgWVurC+KOGxBrkWlEKr3S7txBaesLoXar1eU4+Z74=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OdfyZezysQmpcF8fZZwoDZbJWEnoUy0dyXuYxL91zg2DKVefTluW7l8IzPc8r0rYc
	 UZn8WkiT9cXpHPXJSeFRWdfRwdXWGI5XeMyIMcqylWaMyKPbXvdYalDs6UXvAVxXdm
	 zVpempDzmK+s1w90W3F/HYrSBwRMK9sfHvHop5AIjqVdBnRv5QsCsqtQ/yONH3HnUS
	 UpH9seDAdev+kDmakiN3fJw3WfH//FwDyKovv3YGB2aqlItRyckseMd8ZHC2vvFq4T
	 Nk3ozuGqM6HMvvadSwGLTnB0l0Yo6SxtVv/WaDwWvayvzF8jxICmxjqmpzetPlD/1L
	 hgdZ8LE6VA8NA==
Date: Tue, 22 Dec 2026 11:56:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Robert Foss <rfoss@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Bjorn Andersson <andersson@kernel.org>, 
	devicetree@vger.kernel.org, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	~postmarketos/upstreaming@lists.sr.ht, David Airlie <airlied@gmail.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Stephen Boyd <sboyd@kernel.org>, mfd@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	phone-devel@vger.kernel.org, Lee Jones <lee@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, dri-devel@lists.freedesktop.org, Abel Vesa <abelvesa@kernel.org>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
 clock-controller to SPMI device types
Message-ID: <20261222-nippy-faithful-beetle-1cae18@quoll>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-1-ec6569ea3b1c@fairphone.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-px8618-v1-1-ec6569ea3b1c@fairphone.com>


On Fri, 18 Dec 2026 17:39:39 +0100, Luca Weiss wrote:
> Add the clock-controller name for spmi-clkdiv to the allowed subnodes.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




