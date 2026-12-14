Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240403;
	b=gqKqjHApEORrNMyducm9+VfGgsBMaSHErzqS8OKBRHv/oiUCptRblflo5JBSDT+0lATD
	 ZUN0kUAr1tfy5lflljiLUkOcTEnjKPIZWou3AUdq4GAAb82y382xC+QCG9pBgm+3/xF1x
	 aaIso8ln+Du0oIuivc0c1cFxVdTtBjMDrp8gL1L8R+c+H2Nkz/67dxU5vYeU4319i/+e3
	 F28g8SxQ6+mYnsQ18l19amdx6b2lryK33H5RhWDHdEYLmaMsVl4S6arB+worr6h7gPyX0
	 shDkdTTeQ3iK6krPKEP33a3KjdsHuR1Cd578DCNSlo00npDtjA8IAObQmoSYeaHHEIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240403;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LX+bOD+1AfDxWTT3ZkQVMkb5kT2aBS+Uj6kxFO2UQ7U=;
	b=vaQfyv9FEsaCTx0cMByqvl2TtSUv8yMkFQBqU7EyJ7QFXJtDPyrPGDZPnIdVAX/zRGZN
	 KBpUX08NqQRuTMNuLtN2DNWMB7hi2kxBUgRe1zkyKvHkH2mujtwuBAoqKBVDM7TBBAEQd
	 fe2z7BFdulTDMfsqtA3t/tQ6oTVFVm7ZfXEMRpele3svgnmAWVZaqTkmojYm7Fefr6qMJ
	 Hhxcujt3tcsN4B50wLxOjfTQ7OApc/qRK3wCnaZBsxLzsYFCjJZTTcOf86o+lTsZgN0Zh
	 EoUWfuGYsheePmvBjY4iEzlmzBHtPELVgdIBjgXXvbNalN9+Kyh2R4cQEF1V6ZHdaSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKiXM0f4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA29C606A32F;
	Mon, 14 Dec 2026 09:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKiXM0f4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 741CC1F00936;
	Mon, 14 Dec 2026 09:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240403;
	bh=LX+bOD+1AfDxWTT3ZkQVMkb5kT2aBS+Uj6kxFO2UQ7U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UKiXM0f4P9DdglOwN7KDEQt4IJrMs4Y93ybSwl1WJoV2akYPEWGGCX3xRdx8IIMPG
	 x5+PSEmyhnjT9AJqqUVxwIn4H+EXxhRJcjefLdOYgNftsWkpA+rlBc7R6cnTbwkQRJ
	 gNJ5iEhf7J3hdHYeA8hZiWrzYJ7UgXxqLRRBqsadvyt6VdafLVMH2LIA34qjKeUhg2
	 gNnoXTC7SYhQdAgnpdhBpQieenA52JvngORn/7RFzZsHzJyfxDPZHXAVD5lmFX0cho
	 leAZ7izcz6qEUtqSaZPnbjTIAhL3ofS0xY9vltFgbCtUsiSlCY9iqZ+uek9C1WDj4E
	 5XItzaVxQcYUA==
Date: Mon, 14 Dec 2026 10:26:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sumit Semwal <sumits@kernel.org>, 
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, 
	Tiffany Lin <tiffany.lin@mediatek.com>, Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
	Yunfei Dong <yunfei.dong@mediatek.com>, linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 4/7] dt-bindings: soc: mediatek: Add the MT6983 VCP
Message-ID: <20261214-indefinable-wealthy-kraken-cc0c19@quoll>
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
 <20261213-aries-vcp-v1-4-29d691be3039@yahoo.com>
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
In-Reply-To: <20261213-aries-vcp-v1-4-29d691be3039@yahoo.com>

On Sun, Dec 13, 2026 at 02:05:09PM +0530, Venkat Yadlapati wrote:
> The Video Companion Processor of the MT6983 (Dimensity 9000) runs the
> firmware that programs the video decoder and encoder engines, which
> it references.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/soc/mediatek/mediatek,mt6983-vcp.yaml | 99 ++++++++++++++++++++++

Please read writing bindings and writing schema.

Best regards,
Krzysztof

