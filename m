Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415007;
	b=lBr3NJs9zhcKoN2zK+8PsqaGjmR5qrCPzyUQjTwTchZMDAbGqu49KL2EtwU6qhC5A+57
	 tXUjzrPgd/sYQoXx8+z9tAf8YaQ4bs0U9sN7qeMXW9O3f3udZFd2gmaWJ78l6sut74cuz
	 e90hBsQ8GjMshaVQDy9GA3cFM0JS2VCVlAx6byNvrQNFpzunz3D/+S/F02+zJ5sY0s2bv
	 y7yFaaKLHg2lqqFSOlwz+FROAYjwImHZVK4rR3yDVMmQ3+CQs4/ZmCauvOIYQGTdRfSw7
	 9GjJ0P86Mwuzjx7cFFOqhaWMh6TTd6aqlsiEFBlt2KUeR+bG6i9N8GJZ2Xa+vvxRY7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415007;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=IbRsEtoT77xCxCWLDSflhT7XYbXF+YWFygzvC4zulGM=;
	b=HPA2g95jldY0U+Au1Ff2wtDITcJbpZWuib4aMg5KZ+ZVGTgIBG72FDy1gAXTcUbLlTBB
	 geqTwsY9rphDDYG+3Y+u9acLyThVAEhJJqLXrH3n/uBe3a5pREYwVajNHSMr5MSwGJ/QQ
	 X9dXzgkvQUx+ZXp70OtZ2j1BjeewluaTSXVT2g4V9RqfLBA7eao0dID/5e5fp1LT+HhKu
	 AyyJMqntSjy8gMJnNMugS6lbqkTgb8xJPjHh3AnCfvA0rVAHMi/7lmLAKzxwnGKI7tTiJ
	 NyO2N8Qn6HdJbC6cOBGrLBhzb5M5ShB9my8eD4Ib3tLGb+KrZkizRLn69t8I0WlqB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ahVp8OkO;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1112A606A68F
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1112A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ahVp8OkO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 07427176A
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 01:56:44 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 7D9703F86F
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 01:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797415006; bh=fX1cKoGiKiWZ8mVpzIhlWTMtszZxUgONZWBx2tH77Rw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ahVp8OkO+cZ1uAx5tJPuajK3Ci7A/QIFFWNUXqVHtEvBVsiPCgeo/6E2h0TU/5iiX
	 AApqhpJHBEmNwPjtGrn57/94C0RhK2kYLSajfUYI6QGk/Jp9iiWW7pxLLyyFExFzuE
	 6Kg9vTd247nDdl9f/nONAZwQegOkXVRF60/8TC+g=
Date: Wed, 16 Dec 2026 09:56:12 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: venkat.yadlapati@yahoo.com
Cc: Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	Akash Goel <akash.goel@arm.com>,
	Karunika Choo <karunika.choo@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Ulf Hansson <ulfh@kernel.org>, dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: gpu: mali-valhall-csf: Add MT6983
Message-ID: <ayJgPCNbij_Oc1k4@e142607>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
 <20261213-aries-gpu-v1-1-dce6149d3a96@yahoo.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213-aries-gpu-v1-1-dce6149d3a96@yahoo.com>

On Sun, Dec 13, 2026 at 02:04:38PM +0530, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add the Mali-G710 of the MediaTek MT6983 (Dimensity 9000), whose power
> and frequency are managed by the GPUEB firmware like on MT8196.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> index 8eccd4338a2b..be2512873c0d 100644
> --- a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> @@ -18,6 +18,7 @@ properties:
>      oneOf:
>        - items:
>            - enum:
> +              - mediatek,mt6983-mali
>                - mediatek,mt8196-mali
>                - nxp,imx95-mali            # G310
>                - rockchip,rk3588-mali
> @@ -127,7 +128,9 @@ allOf:
>        properties:
>          compatible:
>            contains:
> -            const: mediatek,mt8196-mali
> +            enum:
> +              - mediatek,mt6983-mali
> +              - mediatek,mt8196-mali
>      then:
>        properties:
>          mali-supply: false
> 
> -- 
> 2.56.1
> 
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
