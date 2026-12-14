Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269249;
	b=pz+obJ9I1ijrV4c/meAPE4MbRvwYFjKqkJHhsdk0yNx817O/BaF2Lw/5q2zTy5DdEETK
	 ltU9rdPlXSI93X0uWpmJ2Uh8SaPcxf+VA4W+3wFQZLqoJTJ9Fw+1NA3RQ+uCoqMkOaD38
	 Womcpxut0EjxlOxPEXcurxfy9M50gIq6l6tIrgXJI9IOuv0Rfx7EsK2BdazXJfRM5cv2w
	 n8lkoc67R9rrl8mLQ3R9taICbfan0JQgtTnLmL7u15AMWcl9OUTlQYBEJEcSlQQnH8hRp
	 j5diP9asY2VKWnQz7q9wsmy7i427KXaObe9gEeqIEp9P/DtyPEXyDzNTXLBqRkX38Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/dSYmr1h1nd2tghrvs6o+Xb8xnAKp3UHsUJKacEQTP8=;
	b=LresJV1prwDioF9GCQW7BfqHFmv3eMNToV2jdC6a5ZgM65bKVeFGOQT/xXdOaETVr/ZG
	 h4V07pUOwr9ucK/zwyN6DkmNS/2qcZtjwXqZWgBURT45fKBwGAJAwZUCmV8a538X+vkrb
	 euGHAOLANvGAT+hPlN+w6xlt38tmqYbEuCmmQ6AVrxIqPqKTUrQiP2p//IqRc3Piu4xQ0
	 tpzCkPQTGl/f7srm6ROpnIHjpT6qVixy/yfXaZgsFIzooyr4MMqlRrLTPXv2V0Mg09/Dt
	 J1B7iGcUXMXAR15SPTGShgKmRauM/fTTYWpSVzQIC75p9WN4RoWDA5JEcOLvCDmINdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9Pi78Vl;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50387606A327
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50387606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9Pi78Vl
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4d28f75d62so542637866b.0
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 09:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269248; x=1797874048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/dSYmr1h1nd2tghrvs6o+Xb8xnAKp3UHsUJKacEQTP8=;
        b=O9Pi78VlZAH+ZsxGWbwZve1zgeOp2NlNU2W6NIIOsscFH9T3edi5dQMdCXA6k7HkCG
         Xw68HywxJ7fGWQyHR55Tgu0Sp6nd6oq78DNIaT2otT8EedEAUa+c6wTWIKX5IX0a4L4y
         ztkLMWV4EuSkjV2q4WQkI/OqCagKDwTYC0IfKLCESBg6kpb6Z4/XZv15mPygaxYrBBUy
         pxkZ7mr74U8b+/jZ6UOj/4te7qhusFKcF/g9LTNd9S8/Y9+HCTM62IIjc4NIWgiKzpNb
         SMy1b7I5aBFtM8qu0jAIzjv7YjivXqYg1IaMpsQhZzCfE5RLmrSL0sLtv0HoVZ4O5/Hy
         XBnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269248; x=1797874048;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/dSYmr1h1nd2tghrvs6o+Xb8xnAKp3UHsUJKacEQTP8=;
        b=FbxCfaYmWfOwkRXKT8Sj0V5L0uBPNOl7T1h3QI+KR5765wZ9F3+GmtoXyUFchRAijz
         cp52AIayiiJZMjvKveiEMXTN2snuLv3VdMG45FIt79bV+X45/sNAxD+skZgDRdaqCIV0
         2Kq4cCg1P99sG1nwWhYpMAIi6xtRa+yDSytm40ZBRCZkumpSVL9SJwUV86WHji22yxN5
         JMWOerfl5padNd68ePdkm7tmbO7RvwJTFj7kj4kDXHK3d+m/4G4F9UPEPkHznr9vxaQh
         5FQDjRSaKC004aBVZMULMTlUSjOaTjL+X8aEHkJ6q96rnbq9HHIwYo7rm1Gde/F/FETj
         OcpA==
X-Forwarded-Encrypted: i=1; AL+hErFHe6WbPYWSJeSSvGmL8VuRLlgeOkshLr34M62bVhyu7jzw/98uCPT31Lhoj9YhUo6gV23zTkJzxpOLTw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8OJj27sAQA4sKgHe2IrxRyVP8Z6jzWF60LqsBMv8KbUhOkDHho
	1+WNUjoES03rY0CWRnkTauTSL7rpgFRW9hwSnnsmPPR6BwqOMGUUNKyQ
X-Gm-Gg: AZFdTZeg1/59IQ+tWB65cdO+2YTayFf5sbDJ0nS+N2wKwIeKBCkFZuLqs61yiJvFbfx
	a0uT6TAnG13Dg3bkKwWg+vk6n/nm0HkSKmEpxYhliYwn9PmzB1RhWoVQRhUjnknAt4ABT2nT8uK
	C+m852Zd9FosccMV9ADK/HolkSC3tp27JvzkLv9hZFfm3R48URkFUK8oOK6vC2OjcdE4gA1rjsP
	dHmtWoGi1Jn7PrCd7TcpagcVl1j2r2Aj1uYU2DrQOaz9yuPkvc+PyQswyiPvNPj08VYffNe9eHO
	tftsP1eff5kLXEQkAHqM9FW9RmciMpFIPWKmf3BtF26OerzC76tcF2ZDTut9zmVXMOUpPaJPEsi
	78/RbV6V0YXRY8DQOT8bQ0t1LI4gx/gktXOTuquAkspnr/4zcpFIfx33FnEs1WhVD/ESJsBRswq
	FrDGXXvL8aMSnVzt1HLSlq5FMBVXjMdoNatSkZJYHDXh1wvoiBngm2+ArZWlk4BIMB3XlBKRJBv
	mxUtCsjkHxBfy0rmUV76m1wmZtRSBcngdLHWSAO4n//nGkOVYnc5bMvset7MlZXs5Cm4rf9+cxm
	5Ug1+VkKlXitdscXM6yO7v58VsPGnYPh5Z/kAJkQLNfMOG0Xrueube6w+kldiNvwIR4weIeFdaO
	tT4itz5aaf9WKA2Lq2DWSH7+Z1ZRhUTZddM7TH0OwyJezmuZE+Q==
X-Received: by 2002:a17:907:1610:b0:c55:4874:e8ea with SMTP id a640c23a62f3a-c55f39ce9f6mr477480866b.46.1797269247469;
        Mon, 14 Dec 2026 09:27:27 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:26 -0800 (PST)
From: Stanislav Zaikin <zstaseg@gmail.com>
To: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	phone-devel@vger.kernel.org,
	Stanislav Zaikin <zstaseg@gmail.com>
Subject: [PATCH 0/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add peripherals and panel variants
Date: Mon, 14 Dec 2026 18:27:19 +0100
Message-ID: <20261214172723.674944-1-zstaseg@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Xiaomi 12 Lite 5G (taoyao) has two display panel variants:
CSOT + Goodix gt9916 touchscreen or Tianma FocalTech ft3680 touchscreen.

Patches 1-3 describe more peripherals:
* SPMI ADC channels and thermal zones
* PM8350C front and rear flash LEDs
* IR transmitter on SPI15

Patch 4 splits the board DTS into a common dtsi and per-panel DTS files,
as was done for the Motorola Edge 30 (dubai). This replaces
sm7325-xiaomi-taoyao.dtb, which shipped in v7.3, with
sm7325-xiaomi-taoyao-csot.dtb and sm7325-xiaomi-taoyao-tianma.dtb.
Patches 1-3 do not depend on it.

Stanislav Zaikin (4):
  arm64: dts: qcom: sm7325-xiaomi-taoyao: Add SPMI ADC channels and
    thermal nodes
  arm64: dts: qcom: sm7325-xiaomi-taoyao: Add PM8350C flash LEDs
  arm64: dts: qcom: sm7325-xiaomi-taoyao: Add IR transmitter
  arm64: dts: qcom: sm7325-xiaomi-taoyao: Add CSOT and Tianma DT
    variants

 arch/arm64/boot/dts/qcom/Makefile             |   3 +-
 ...o.dts => sm7325-xiaomi-taoyao-common.dtsi} | 262 ++++++++++++++++--
 .../dts/qcom/sm7325-xiaomi-taoyao-csot.dts    |  37 +++
 .../dts/qcom/sm7325-xiaomi-taoyao-tianma.dts  |  13 +
 4 files changed, 293 insertions(+), 22 deletions(-)
 rename arch/arm64/boot/dts/qcom/{sm7325-xiaomi-taoyao.dts => sm7325-xiaomi-taoyao-common.dtsi} (81%)
 create mode 100644 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts


base-commit: 457855803966543b2fa0d6407e87df50820ec572
-- 
2.55.0

