Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240498;
	b=eRG6dRLTnJwFuM/xtbJsQiRNx4dtD3vgU7SMTFbitaSUkt8cOLVnPbAOee9eG/ZKCQD5
	 9yDGUvwQ5Ic+O3/b3auNgX+vKr/NUjM9iEXTSvv0kmHxaWjz29E/yU1lHPEri2uADagq+
	 v4A3j6TvRolhegI2BvfQbdWg9zXsfaS/OFQfWlQxxJ1iljcQAvEqnr3PZKkVFLTRUgtii
	 41S01Y9vSY4/Hsnpak063bq/Y8v5yuDWFsJo+oB+QrtzvqdVVXRhBQX+WfXonGTVm+dpG
	 7m8A/q2cB5Dg0JAo2YrtjdVz6xaFnXRsukaKufXv/OBrMzeBcjbRs/hUilIAUXl79Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240498;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=we3kxjakFKsdOZ3fF7zFjdR2G4oFLitoyaJUsWWk+nM=;
	b=2iyfjvnCRpxuGEEe8VToHLjrEYG5HBLDvNJeyC6aH4Akh7fSQIJxoF17WLezey8hr6I7
	 EWfLr45MokiEKFHBfrNQbFofl3tOUrcjwR66qTeQdAASWyjEraaFIF2Ei9CUDV7vQ8kgy
	 P6WDbTAdWuQJEulf30Mwa9zVGnj0OZbhBhe2c+tw30kSHyjJVDfKH95wrWVOgC4dpesKo
	 ZjJEQdrlDWqIeHKyneQziuAwnA73wu/TWcSjIpO+ftlEOjadJLWtV9P2x++ccTqWxdW6U
	 j4ivpf/Y4Mc0v4Eh5HsmxwlWP45mgjnAU7KoFaAmsuEe8LwhRrx2H232rFm2Iz9rWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLJWcJwI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D267A606A31D;
	Mon, 14 Dec 2026 09:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLJWcJwI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDDC21F01563;
	Mon, 14 Dec 2026 09:28:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240498;
	bh=we3kxjakFKsdOZ3fF7zFjdR2G4oFLitoyaJUsWWk+nM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dLJWcJwIRbl7BA1qZ2EjYBORftPVFLdrov/pN07KP6Uc3NUdGdiHA2e3+T9EMCzv+
	 1MU913ruiKsPh9cxjbqFxOiTaEgVtAEck/X1NZ5NzvBZzkc5Yw7kdhxR4y37Bjo6u/
	 leHZMUpf6L22DFFdqiqNsMU1jQ9pzC9FLnhOkYcOXRfIbgeDIgsygNDElvtZQ4MSB8
	 uSbxQSIcvRVhw8XPQXwe5WYwUvrEZDCO2jhd0kYo4FZMUlC3x20J+qczVpTZ/q4uDX
	 Vjhv79I29gHJn4XK0KZ/l40xmTrOfEXG9H6M9hPtojWdM8b5nS51pLHi6Z3Uf/17pc
	 TXbPUKIR++QiA==
Date: Mon, 14 Dec 2026 10:28:15 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jiaxin Yu <jiaxin.yu@mediatek.com>, 
	Shane Chien <shane.chien@mediatek.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 04/11] dt-bindings: sound: Add MediaTek MT6983 sound card
Message-ID: <20261214-incredible-steadfast-bonobo-b9ac43@quoll>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-4-686258d9d0d8@yahoo.com>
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
In-Reply-To: <20261213-aries-audio-v1-4-686258d9d0d8@yahoo.com>

On Sun, Dec 13, 2026 at 02:04:48PM +0530, Venkat Yadlapati wrote:
> Add the sound card of MT6983 (Dimensity 9000) boards with speaker
> amplifiers on the enhanced TDM output and analog microphones on an
> MT6338 codec.

Please use subject prefixes matching the subsystem. You can get them for
example with 'git log --oneline -- DIRECTORY_OR_FILE' on the directory
your patch is touching. For bindings, the preferred subjects are
explained here:
https://www.kernel.org/doc/html/latest/devicetree/bindings/submitting-patches.html#i-for-patch-submitters


> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/sound/mediatek,mt6983-sound.yaml      | 108 +++++++++++++++++++++
>  1 file changed, 108 insertions(+)

Oddly this triggered bot's errors, but I don't see any suspicious code
here, so to be sure: did you run dt_binding_check?

Best regards,
Krzysztof

