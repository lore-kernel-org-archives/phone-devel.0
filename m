Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747910;
	b=ejt3tjXpmvU46c/hLZ+mOtmXs1vTUW0lUfwyGWJkoEEi5N4KVImmEwwm07yqFmO4Ja5x
	 j1HbwiS0QV3NXCjsyJuSHxQYsYPCrgAQB+psk4HI0U9j1uACOXW+AL8AygQLqKhK5UX58
	 2BWRwdHO2dWRiVY/QmzOO9wQUKqy5Ze5Ym4KZ5puDmLDk+6f6Dn7t6S44rLcAhreurG2p
	 fPwJs1xtXWDVUK7oRQiOAP144peiQc4N9NB369tnNkRSdSTLgN8xjTspS/0BBWQKF7Gtu
	 /0Fj0igbNVHwlrZpU62dzxN06HA7e0vQSm1K5Ee3KGiMb1C5/o0xJOgtRsFvnD8YP9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747910;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R+ncu0oLgzOE3Oa1PfVokYP140sWiTkaX6y6b8BEFHc=;
	b=FMBLpxrvoTg7HidF195WroZIq16chpoaVu0+b9exuRl1+BJXtTsWcrceCxLMlliavOyo
	 wiJTDsILY7NPeDa4KexqcirOyVb1K6jlu+/GJ/LefqDDp8re9aeJTcwbtErYHd0KKhrgj
	 eABZY9X6ExCmfPOcVAfw+U0rU3BJB8YKVHmBv8SQLPez/CNaZTD23PvjwojuNSxAvITMs
	 LJztD4Hpfnn3p0SdGY2KeBQbzYbkXo43Y2X59R/kqZ7mXhH3Bb7yTys+/oqcS4NYrKhlD
	 Zd3N4dxpruFW8dZ7D46Ys+wfdh5xOcCJo6/fPgPpl1Ij0h7uJF3OOs86dpJL7xmF79Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leS+Kh5m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6261F606A33B;
	Tue,  8 Dec 2026 16:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leS+Kh5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01F241F00A11;
	Tue,  8 Dec 2026 16:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747910;
	bh=R+ncu0oLgzOE3Oa1PfVokYP140sWiTkaX6y6b8BEFHc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=leS+Kh5mHobG1iU1hpFzgYJmQ/0F/3D2ulh5q/JzFx58pxr6KzHsyAs+Tq3MqNqFx
	 4s0oiJsGjOp2z+fp6Yj0T3gfrmZyphGKeBo5fhqqEUtbF2lr0k2+VFU4vAFUABxUb/
	 VYlxaSTW4Zj1qPSpW8V9kZoxtO9t3PyIq3jgGhT35NdH5ya45/Wx0j6V4rl7zuRpiT
	 B2a6v1J2rzowZzsWmTtkDn8RnnsUfLRpiUbzXZIU+TB6q4gDRtQpt54QJrq0N4u0go
	 s1yT5dMlpz0VF0rFrjdjrEGLsstg/p/D9+1SGmjIG7txo6DZrwLBwzMRtoLOu0y83A
	 M7zXvtOFaH0eQ==
Date: Tue, 8 Dec 2026 10:38:28 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-media@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>, phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	~postmarketos/upstreaming@lists.sr.ht,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: media: qcom,sm8650-camss: Fix
 swapped clocks in example
Message-ID: <179674790807.920286.10955713875391015912.robh@kernel.org>
References: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
 <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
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
In-Reply-To: <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>


On Tue, 01 Dec 2026 17:01:18 +0100, Luca Weiss wrote:
> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
> 
> Fix this situation by swapping the clocks around to match.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

