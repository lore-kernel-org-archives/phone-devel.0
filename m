Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627408;
	b=30g339bvURz7iZBKc+94b/z5b0y4Jev8R0MQ4CD61XrijOUJiEub7Mf8XVax2ffHSCSV
	 7XbcsE7lut8BDbzyp651MZvu2GFTzFQQdpBAat1O9KymlYoGTp7eJkjjsRf/bEZXeZLeO
	 gj4MdYl/lAEf2YxfaConW0rAhrRTQ1KxMbwevqcpaFwtSO/AdZO9ahVtBEimvecq7QT2K
	 YUNhSkHS23+XK9Stg6Enm2uAp7voY1SfPtPsPNYulMl85INndn0lVfpMvFXvO7iTQ3dQ0
	 rkoWQUpk1KwhHtPlu7StezWTDyk9NmwTXpzWX0Cqnp9TcBDmslyJ5mg+Pi8lIerZyxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627408;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=kMf95ldCLbZrI4GfyUaii9qBMjLxoiYP8qJ7XkAjjS0=;
	b=uzPuQsynRAWVAhskwz+YTp00cGykmxi+sBZQirtaSRWdWpcOSzOKTHB0UwERDt1H+G4m
	 6/s6sas4RGEwMg3FRAN07ug/o+0UYuRD/VtQ7LjPVKAT3FreRVhbf6an8bYn4R81JQJjJ
	 x6nJWvOV4KncVU5kHxpbRKyr5QhUU+7tTNhslLt+WSdr80rSDfsQws09Vs0AtOARwOaZs
	 2FK7kVdqitfb1ftTJHxQSz6xMoYO8xau8U68HLXNrkGR/Gyla8xk1swVlIhd50XeALae+
	 iNK1Np50KbEfW2ia5/iEwX/xRRqOYb86ny2qREg2xaF0ESe1/FOIN+3o0f6ve+x9XeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=AZBJuAuv;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFD9606A31D;
	Mon,  7 Dec 2026 07:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CFD9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=AZBJuAuv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=kMf95ldCLbZrI4GfyUaii9qBMjLxoiYP8qJ7XkAjjS0=; b=AZBJuAuvhs5+aO7VKoftYagIzS
	uifglg4Mpgt/KVp7dzYICTqiqx2Sc8VqzWQFWmz0NMNEZqSg1EoKn6jvtotvwXJ+sw4v9w+f0q3Rd
	FStpyTs7rSkjD1Cwqmf1+nLdAgJpQLuYj0hRFUArfS7oCSgq68Gv74FVavWwOUqLaYzc=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xaSrE-0000000GkMm-0L6S;
	Mon, 07 Dec 2026 10:09:56 +0300
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
Subject: [PATCH 0/3] arm64: dts: qcom: sdm630-sony-nile: A few fixes
Date: Mon, 07 Dec 2026 10:08:22 +0300
Message-Id: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQrCMBCE4auUfXYhidKiVxEf0nRst9hUsipK6
 d1d7dt8DPwLKYpA6VQtVPASlTkb/K6iNMTcg6UzU3Ch9sE1rN1U7x3rnD+c5QZbE/gqbygn3x5
 xiL6JEWSFe8H/sMD5slmf7Yj0+CVpXb8JK7g4fwAAAA==
X-Change-ID: 20261207-sdm630-sony-nile-some-fixes-c1b9e4a17aae
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, Alexey Minnekhanov <alexeymin@minlexx.ru>
X-Mailer: b4 0.16.0

3 independent but distinct device tree fixes for the Sony Xperia Nile
family (sdm630-sony-nile and related boards):

1. Set pin properties for the volume down key, which was missing a
   pinctrl description.
2. Fix the touchscreen interrupt flags. The 0x2008 value looks like
   a downstream copy-paste.
3. Add the missing SD card detect GPIO.

Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
---
Alexey Minnekhanov (3):
      arm64: dts: qcom: sdm630-sony-nile: Set pin properties for volume down
      arm64: dts: qcom: sdm630-sony-nile: Fix touchscreen interrupt flags
      arm64: dts: qcom: sdm630-sony-nile: Add missing SD card detect GPIO

 arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-sdm630-sony-nile-some-fixes-c1b9e4a17aae

Best regards,
--  
Alexey Minnekhanov <alexeymin@minlexx.ru>

