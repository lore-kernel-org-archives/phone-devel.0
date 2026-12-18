Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576891;
	b=22vWMjKMZ7iqiPy5NWZ/RrfJt9o2wtLGGM6EZdyl0uD0UVhSK4KDBAU6MxxoLU0DHkw/
	 OkN7kxLodT8SVRFt/B08JCcaQANiKTqkKQPM5nyfHfAj6mwu+N/jP7eGOrfw6T36AvtEi
	 wR+k5bGG8HhOFLTzeQb57En3Oafdsxe5r1auU/x4iYG0oMEWXd+yCLXv6eaj62OZp+e9h
	 hGgRaYCipbDfOUJN+IM8+70bCJbLOQLPEVY2rkdIHXT6eqRzasgAWKp+/kH/iP/YMIa2l
	 yapFpQAXTNAYNfYOx3e9/yB3q4Cu6Ftgc6f4icyyI7VImPF6LOYcZqq/PlWKg9nH35g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576891;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TvNLA+QRSfPzNsgrny5PgercFwUDLTdHIkmo/vjSRRA=;
	b=qaE7yRS3cxORsb2fqb8oid/LeuVq1GQZ+yF34m8xKoDooUhBS6115giaLORcQAKO7k6f
	 +nRatoe6KdTD3J6Z1IqhhrZLn4/BPIs9cow5O4X3u9WEIpXsob88sRcegBEuI+2arLBSM
	 zF83aFglbsNm56ZAKTC//NcrvJuaJG9dWKw4rCtzA3cINjl72fR4mXvHFlOEa82K0zqxY
	 DJiyloOf4RAP1/t5P1SpwDXEkx+wszKeeXK/82qn0M9Py5L1PDKOUcnkimN0X9nyGuyhM
	 ABTZwww6yTiEYfv0ms7LtUbA7O2oeAKTJ3VmIcDt9/tBUH/mPXw0V9QlxpJEIUy41rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcXxBAP5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A647606A32D;
	Fri, 18 Dec 2026 06:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcXxBAP5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD191F000D9;
	Fri, 18 Dec 2026 06:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576890;
	bh=TvNLA+QRSfPzNsgrny5PgercFwUDLTdHIkmo/vjSRRA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lcXxBAP51PiyDbm84cb1zzelDTgQl0sEkuLNSC0ELmN/9n8H7kc7V7NbM12B5h3v/
	 jDum0dr3M8wQbiNmFS6VzpO+RlDCWqV2uWXrD6SFG4ZoDazv6bDUjUFeFMgDzAcSrN
	 aDLGrEH1vNvTMz3OR9hoQ8u8rtFGh2paJAbI/zkGgwAbdlOv6+8WUhu2q8OiCAFtsM
	 HJ63aaRLohnGp7nvIpBBBpvYaEEdvamvMvtsKY9tfFXPmBDkdjmOr6dDif9U8jaux5
	 uA3HaD3XB+gGbAn0NmHsg2z0Vj7zkCAna2xiMeN2c0Gjn/onFnhl3xNZ+rmN0jicnx
	 tCaPsVIjm3CrA==
Date: Fri, 18 Dec 2026 07:54:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Conor Dooley <conor+dt@kernel.org>, linux-mediatek@lists.infradead.org, 
	Chen-Yu Tsai <wenst@chromium.org>, linux-kernel@vger.kernel.org, 
	Philipp Zabel <p.zabel@pengutronix.de>, Mark Brown <broonie@kernel.org>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	Stephan Gerhold <stephan@gerhold.net>, Rob Herring <robh@kernel.org>, 
	bui duc phuc <phucduc.bui@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, devicetree@vger.kernel.org, 
	Jaroslav Kysela <perex@perex.cz>, David Heidelberg <david@ixit.cz>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Takashi Iwai <tiwai@suse.com>, 
	linux-arm-kernel@lists.infradead.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Shane Chien <shane.chien@mediatek.com>, 
	phone-devel@vger.kernel.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 06/16] ASoC: dt-bindings: Add MediaTek MT6338
Message-ID: <20261218-boisterous-wondrous-kraken-3a5c1c@quoll>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-6-d756b6ec56c3@yahoo.com>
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
In-Reply-To: <20261217-aries-audio-v3-6-d756b6ec56c3@yahoo.com>


On Thu, 17 Dec 2026 02:30:15 +0530, Venkat Yadlapati wrote:
> Add the MT6338 audio codec found on MT6983 (Dimensity 9000) boards. It
> is controlled over I2C, and returns its analog microphone inputs to the
> AFE of the SoC over MTKAIF.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../devicetree/bindings/sound/mediatek,mt6338.yaml | 61 ++++++++++++++++++++++
>  1 file changed, 61 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




