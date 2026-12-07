Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.245.251.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644977;
	b=UUOFiSbndmg+8RsbnCKo6oHrWJCz5VEWGBeKVYQriOgnNqpiBA6OqtfgePHrkU8x4ps6
	 z8nn0zHg364UMQomkuzR1sE03E40F2Jw67Gm+M2vtOZ6/QyCqniElUJa+sowXTBdimGwt
	 RpvFwTlRzZH4RY1yq70NMAJRibeMaWAeL85MgyoAs7Ni2eFU3/pLuVU9FYN4oehGaVTEh
	 RfvYcWRCdmgV2e+3aWyzn3xBX1RgZFdZFAt9sq+GuC7ZPoNIbhytAILT7m2s9jX/ItPjB
	 M2fdlrPbbXrRGYBP70CmaYiWEO5cn10lUwcHlGwMfK1Xr0OwLPwuj3kYWwD73JEafwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644977;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=QR6rZmkI238+/Mn4so4HBxDSk/I1e4/vuZ1rBLKRFE8=;
	b=yZoXOelHLL2nQj9+73UpTeUZzSCk7esfKvnGEbeALvWRH+R+y6dU8uUDWKF4vqTS+vpJ
	 Ew58g6QlcTy9ZwlYvrVaKW9dX6S4NTREpT45NR8MoCMIQ5SX1B9XsV4nRcxEWjG+XDS4w
	 IY7It7IbEVdd/wPJRcLZJ7rv5AjeAn0zB0gYvtHyPd7TxR4hVwkAWwUlWxL3ZTAajO40e
	 zTT1knUHBLngqnqtZpElm244zlxq2K2jFevGR8hxHPr1kP8j4nwlMXGaZOKeeQHxLkfdb
	 gYsMmzpJpjNoVtFZZKAjwAg7TTEM/MHTcHWeg/5fHn6Pl9NlQEsHFcss0YQmsXp1dOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fhannenheim.net;
	spf=pass smtp.mailfrom=fhannenheim.net;
	dkim=pass header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=knYCNVeJ;
	arc=none smtp.remote-ip=188.245.251.181
Received: from mail.fhannenheim.net (mail.fhannenheim.net [188.245.251.181])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 792FB606A333;
	Mon,  7 Dec 2026 12:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 792FB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fhannenheim.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fhannenheim.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=knYCNVeJ
From: Frieder Hannenheim <git@fhannenheim.net>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fhannenheim.net;
	s=mail; t=1796644968;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QR6rZmkI238+/Mn4so4HBxDSk/I1e4/vuZ1rBLKRFE8=;
	b=knYCNVeJiY6fdF8wjVWPktofSLzP2ac5uJNhIgWYy+Oz6GuTkX4KMJc7g/lLOY6SZ5vV9U
	qfrArdKUlnCmxkkxN36BSRRJzFPN28npPT5A8311NNL1Q2tId0Gvn48BaWaGPnJviwoQqH
	1KnKuzMIm6HZ+3hE8Oca82KPCXuPZog=
Date: Mon, 07 Dec 2026 13:02:20 +0100
Subject: [PATCH RESEND v6 1/3] dt-bindings: arm: qcom: Document OnePlus 8T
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
Message-Id: <20261207-kebab_dts-v6-1-94aecc0b5bc5@fhannenheim.net>
References: <20261207-kebab_dts-v6-0-94aecc0b5bc5@fhannenheim.net>
In-Reply-To: <20261207-kebab_dts-v6-0-94aecc0b5bc5@fhannenheim.net>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Robert Oscilowski <drgitx@gmail.com>, 
 Casey Connonly <casey.connolly@linaro.org>, 
 =?utf-8?q?Jean-Fran=C3=A7ois_Bobier?= <jf.bobier@gmail.com>, 
 phone-devel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Frieder Hannenheim <git@fhannenheim.net>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=744; i=git@fhannenheim.net;
 h=from:subject:message-id; bh=cq+UGiQSC65eUjxtUXxODoPGopNDw7pmlzS9VZR48PY=;
 b=owGbwMvMwCWWw1h8YvtkuWDG02pJDNliC0JZX1Zsz1rhrSq1UqbW7PaD1jkVp5ru/YzJuGOTU
 f3p8bR5HaUsDGJcDLJiiizO0yV/2FcK6+iH/1OEmcPKBDKEgYtTACYiy8TI8GCSf0t09cLtwsKz
 gm/Mltr3K3qJCqNl9/mFFx8E/1g4qZ3hn9mBGR6Wukvimhu3n70kFK3AXB9QJH+zZPJeJm2fReo
 nGQA=
X-Developer-Key: i=git@fhannenheim.net; a=openpgp;
 fpr=439719F83F79132C2F57FE216C0173C8B7931E53

Add compatible for OnePlus 8T

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 50cc18a6ec5e..c21ef16e9ac8 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1067,6 +1067,7 @@ properties:
 
       - items:
           - enum:
+              - oneplus,kebab
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp

-- 
2.56.1

