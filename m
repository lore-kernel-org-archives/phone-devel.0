Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427426;
	b=oNY5zfUbe6yM9foT4zo40shBXer+Mybw/JrvCEMCVD46wuzOnsK/O70fQYPvKeTsIbTg
	 nY9GRH5j95KZFf7NJPyHP4Mk+0Uf8jRtVG9mni5JOk6OypTsB3z2ZibxxgOOsTmWfSN+Z
	 EPnpeNZEzcPgt6wVz3ZQdq6OjF/d4pc4O5kUtJXjCXk9xyVpR4PGFAW+DJrFqcyLqxQ2Q
	 EXecSMEog3DXI9zRCsgjLq+TmBUTtkYz84eSBabjFX6Wymnww0osavfqfqSwrz43l7UlY
	 CU/ZLecgVCz361onq7q2BlXU7Z/O/gcMsFQKxfm1lUDhtzp8/fK959hKom5hQBrTxIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r+AgNbVwVt3eLJnah9snvUy/TgCXQxGczKalfuYwkfA=;
	b=hKfUaZD/fG7y89KKbrT1dIM2qg7k2QyrI2dp4ISL6kcCHGrlMeNOJnA0BtmIVAuXI+vN
	 /3EhrCfMogPwVWQoCCBzVLmA5eUldVzubbIDSqqf8RI20vPh5HweXeB+VXEWPSwn5zV8l
	 gMza3vK6ygziVLmdlkyPY0JaotHdZLpqbwdKW+xfRoAsyOOW3S5uKVRKprPfkjvxwr43O
	 x3Zeznm16fHyogqn+OK4GscsJ2+6CEFrh/1n+bsqgtQfQUYuVwHLjq2UBt9eLe34sm4Ar
	 HmGdHoMkkvDKHHxHN7BbLwgPT72eIKoH6ZY7CxYnyFHXuqQZX0dSG/1sHVxcu1zW7Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izeEumEG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E94606C789;
	Fri,  4 Dec 2026 23:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izeEumEG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90F171F00A06;
	Fri,  4 Dec 2026 23:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427426;
	bh=r+AgNbVwVt3eLJnah9snvUy/TgCXQxGczKalfuYwkfA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=izeEumEGutVGnqMMJZWo2RgUNHTG7X2El3sTNomvmllSWIoeF2oeE5ogkcDIyxiHU
	 IxRrvT4EObl16N9lkGebWr8u4pORD4HU+FN+zW+WglFdTkwxJcIbu7+dc9cxnOr6jV
	 9tIiBNHsOuUeWC/eQj3hqSL+y8a/q42jO3kwLrHoZptMXsPQ7GgW08dLSyGQ6m7m1j
	 LrAKx7PQOtk+/v6xuktaz0EcIr/fDXbN31hDJPKJhxeFEZYW8p1DedkfpSM/kEhVsF
	 u4l+/rmq3nXYrR5nTO91psoZFXk18WGryukWuB1YsMRIUGNu6wgnz3RtOg0uVObqoL
	 HwJ42R736tHkg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Sajna <sajattack@postmarketos.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-lg-judyln: Enable slpi
Date: Fri,  4 Dec 2026 17:36:24 -0600
Message-ID: <179642739305.1649732.2438241916760597006.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122-sdm845-lg-judyln-slpi-v1-1-2c77758618c6@postmarketos.org>
References: <20261122-sdm845-lg-judyln-slpi-v1-1-2c77758618c6@postmarketos.org>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Sun, 22 Nov 2026 14:48:23 -0700, Paul Sajna wrote:
> Set status okay for slpi_pas and provide the firmware-name for it.
> 
> ```
> remoteproc remoteproc3: slpi is available
> remoteproc remoteproc3: powering up slpi
> remoteproc remoteproc3: Booting fw image qcom/sdm845/LG/judyln/slpi.mbn,
> size 6627444
> remoteproc remoteproc3: remote processor slpi is now up
> ```
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sdm845-lg-judyln: Enable slpi
      commit: 07d2ce36022ed85f4dd13003a094e6bce7a7c8c0

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
