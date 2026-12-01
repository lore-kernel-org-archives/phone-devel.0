Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167834;
	b=VFpwkJPPwze8siSidLp+IBxLtN4uYupPaqhCqENdxDFXNkj7UxDDM3qKB6lzpPVTdX6o
	 zxHDMAJvz2tb7cdtPDoZwitE/RlnvVdQrrg2wqVc0ZrRshn9IQrm8MYUPyn0AHZF6xHpx
	 CIlzxKylqw95p0D+WE4OE24j5rhqNv4KekK+WcsenZD9zDqVW0ZKGzkXEfn9paENydkT9
	 OwtZUV6JGvtuyEx3TgO/UCIBq2uHK1H1Xgs9fYZqgrMCejejOkJy4+Z8p/GqKLXu2x9xm
	 GHJ1f+z6bBjAi8DE+LEHn9uutVa3jPABwoaCN03roYFF7jM1da5BNfFlVIz1CBEIM9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167834;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7I/cbsUK4f4d65kl6Hq19wS+VCPI/rDa6HLbv3SdxbE=;
	b=2Tris2/nIucb4bkBXaiWREi49PZUkYXdKg85jx8qT7jdO8gmQKgh5mbzysdU3XuNucdU
	 JmV/QHOKU0GqRFAtpF0K54hkuEozEq94u82wPRCU+HkDlIj+mYLu/nQlKOM1G97drni+X
	 fCHsFxxOyVvIPECn2mJwcanrBQy0l+ta23BrTI+p8vCvrmEVf4XpTBmySuDEE3BcW5927
	 CeKH5MzC1JDD9fyntSZwY281d/u7bd/kudduxedfRmVtNYeQplv3jn1SWqkDNf6yf5QEV
	 iljwDPMxI+8g2PaaeiiA1/hMSFF3LaCkSk++5hQnnaNegSXx0wtICDEIpIEUeqlgPFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7ihEEpN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C6F606A31A;
	Tue,  1 Dec 2026 23:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7ihEEpN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 746B01F000C1;
	Tue,  1 Dec 2026 23:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167834;
	bh=7I/cbsUK4f4d65kl6Hq19wS+VCPI/rDa6HLbv3SdxbE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G7ihEEpNYWTCHFXznwTZVWPH0qIwa5ZLQdE3UJELdpzuG4w3lzuICholCj+oBND0k
	 gfHCaHEYdrrc4soBEkDJcBmLqsqHt8I3OKIUhya6Ji3qKpVPV7Loj1iglqferdLVEA
	 TtUaga9qzZ5ad94y1P1QGlUXtFfF0kdVlTJidn4FdrrJglXk764moYT1KqBXCvEoQJ
	 eN0yr0m5kAb5UzXgUyIK0k2/atL+SHJrEuT35X4hipzD6FkpT8xfeg+11n9JV/gSXH
	 ShGOZZUhymKk8/3MlwbcHENUW60r/dLUMbCmmQ2c60x0wzTFoRC46aG0+b+ZEQ84cE
	 OAD6PCocMqRsg==
Date: Tue, 1 Dec 2026 17:30:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gianluca Boiano <morf3089@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Dongchun Zhu <dongchun.zhu@mediatek.com>,
	devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>, linux-media@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: media: i2c: dongwoon,dw9768: add DW9763
Message-ID: <179616783242.768025.16852643813264458749.robh@kernel.org>
References: <20261121-dw9763-v1-0-f215290602f0@gmail.com>
 <20261121-dw9763-v1-1-f215290602f0@gmail.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261121-dw9763-v1-1-f215290602f0@gmail.com>


On Sat, 21 Nov 2026 17:49:05 +0100, Gianluca Boiano wrote:
> The Dongwoon DW9763 is a 10-bit VCM driver with 8 KiB of embedded
> eFlash. No public register map exists, but the Rockchip and MediaTek
> vendor drivers program it exactly like the DW9768: control at 0x02,
> 10-bit DAC at 0x03/0x04, status at 0x05, mode/prescaler at 0x06 and
> resonance timing at 0x07. The chip ID reads 0xf9 and DAC writes read
> back as expected.
> 
> The only register-level difference is the naming of the 0x06[7:5]
> mode field: the DW9763 calls the values SAC1/2/2.5/3/4 (0/1/2/3/5),
> the DW9768 AAC2/3/4/8 (1/2/3/5). The encodings match, so the existing
> dongwoon,aac-mode and dongwoon,aac-timing properties apply unchanged.
> The dw9768 driver's settle-delay estimate assumes the AAC4 multiplier
> for mode 3, which may be slightly off for SAC3; this only affects the
> wait after a move, not the lens position. The eFlash is not covered by
> this binding.
> 
> Document dongwoon,dw9763 with dongwoon,dw9768 as fallback. No driver
> change is needed.
> 
> Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
> ---
>  .../devicetree/bindings/media/i2c/dongwoon,dw9768.yaml         | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

