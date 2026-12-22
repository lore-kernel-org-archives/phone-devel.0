Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937000;
	b=D6Zs0lRSDWyPFYLHkwwzucr0pWiQYjI87e2gc0XruvaKMVJcF77ywvT3iHg/eSfM9V+U
	 LzByU/qxuCl6LMegvUC06fNJ1mZfcd/nasGckfSK/dH8FHOhjeU00sHnRmIaIDj93uHoZ
	 /gRlOopmJb2SMCe63UxSsy/3Jg3k56D7dJ5UT1xmp7dX0WtlIq/suzJN8Al9Xnkugzdx/
	 JMR55+CTYUIizIQeXncVsAPagt80tCQkjAKl0nRbxwYQmqnZyuTXz2QuWOpLnIHfB9Alf
	 8r9CJ9HiRQovbTeVn7qaUBFXZWuWI4350WXfJvdHbrIVyh7IxMlvim0Tc+QeKA2viLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937000;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=s5ZL614wrOeRyMVxKWOEkXbo5+LSxRscBW6XinzJMNY=;
	b=YgGFh56lqXE2w3YMfDkGQv9c2MB8X+QzpPYiNvzIjgLwWeNdhMP0zYfVRzKdjdanr5cf
	 PxBytP37AGqQC0FxphU3MTTWOdyowpSUl4GXtrFmgmXrg0RWD3ZLPRTCd6cH3ll+S05V/
	 HfCAmQIZlcT7rMIqnlhsNm5SirvyW87eGzKaTmxIOXUeG66rgGXPtxHba607hi9l4dgQ6
	 30O9a6Zd+lBvA7HJnHAaYTgheP7sQ/ZzD3sbV5EAFri70OXFCTvzaZdRsHDHbHfMw9SQU
	 NcL6KvWk/7dW+6Ts/TQZPH2+laRrAprkAwgQ5dxwWm1K6iT69+H534Fpl2xFA+2rNcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axEjYFKP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983F6606A691;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axEjYFKP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAEEB1F000E8;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=s5ZL614wrOeRyMVxKWOEkXbo5+LSxRscBW6XinzJMNY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=axEjYFKP8ogJZOtcij9he6l60HVKNOyOVeoWA3ie9PJjz0EUVEPk0wnxZIl2RoWwi
	 aJcgmX8MluSOLrMm7K7boRfs7E1lRU3NDJTfg1/ic4PSSayd+LQeDSCmvkRO2p/CcR
	 r7QNFyjrs4gZs2WKNcsCEn99FlAikQCsHzLSypRipsbMzIWpLhL3Cgbx39PJTW7mrn
	 QBEsSEdsz75wXXCKDGzwkotorDjMBy21q1ucR4zYOFCe1wymrYsJEkTUnY1WEanG+T
	 mUTMxSAXeaPRb1SSKvHxqhcPDnyV21fYRWukx2c0zoL89oJkERSuKepiVRZxEpSEAk
	 6RZQs+cSDGsrw==
Date: Tue, 22 Dec 2026 11:56:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>, 
	Maxime Ripard <mripard@kernel.org>, phone-devel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org, 
	David Airlie <airlied@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Stephen Boyd <sboyd@kernel.org>, Simona Vetter <simona@ffwll.ch>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, ~postmarketos/upstreaming@lists.sr.ht, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
Message-ID: <20261222-resilient-pudu-of-prowess-9461b4@quoll>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-3-ec6569ea3b1c@fairphone.com>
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
In-Reply-To: <20261218-px8618-v1-3-ec6569ea3b1c@fairphone.com>


On Fri, 18 Dec 2026 17:39:41 +0100, Luca Weiss wrote:
> Add Pixelworks, Inc. to the vendor prefixes.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




