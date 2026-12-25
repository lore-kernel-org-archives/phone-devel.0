Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225327;
	b=xMbyHh7cZ987sd6MB3Dzo6QhP8ZLon491/CLk+hjVe2gvC9hab+BFIaV6rFfxhk8yaxO
	 7aVcsrH2ZNUdMIoiq6tSG05fmhvpX36VWzBJ3dxvxe512kGZP4PAql3Qtc7lCwtOHfyOo
	 x7GoWB1nEAAuDgzOJ/y0IDq0TrhiitdiMXsA4p2HFRKM6CQI7yG+WxACwe5brO8jSe7t+
	 HifW6bQHccdxX0BJWdkazChuspdhzKDbka89uG+w4pvYzFnOqegGL6TRHUQiIrW+Xof+L
	 bA2Lhtbb1V79FIBQ4gcOwit/NNw35WqpO3AzZL40o2vmqc6vnmInmOB0Wim9pI090VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225327;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=J95wj/pJ2clf8HMzsmTJuPm0gel6IsCG1nE8O+6eTFk=;
	b=ohvG+IVbhkhrnBGIOh/uGGy283t3KsRFAg2/7xtJ70SeLG4Ir1/lSw8tZl6w3daUa360
	 84lWwdm/h0mRKB4DouHjNk1v1hJJ6NOw9uSO2+A1K73MSBg0fcFzzlxltwlxK92Cmmj8B
	 Yu7ZkpY3LpGe+Su+aUaeTCDkmYQ4oZo5lvn5nCiLk4rZ/8ShCr+moKuU964JJUS4Wg1wH
	 IwmwXdWPgADOWwI/TxPHKlj9s0lyx/3VgU+TIM9BPrP4Ab4TP8VewOX7FtZT2I26npx6I
	 6us/im7dh+ShllAv9Y9O5ruEa4SwKPYo5fGk1WJTI53t8RuP4jL2dWoBHd/Yk0qkhrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=qdTytmJb;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=oVDzu4km;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1050606A31A;
	Fri, 25 Dec 2026 19:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1050606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=qdTytmJb;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=oVDzu4km
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798225317; bh=J95wj/pJ2clf8HMzsmTJuPm
	0gel6IsCG1nE8O+6eTFk=; b=qdTytmJbgxDPhPvz7bfTzPwQN1dKolmRZOTUzyl4oTJKduHQ1R
	xBNo5UHFPZcT0+mNWlQ0F6u2mcQhN+6ryWDA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798225317; bh=J95wj/pJ2clf8HMzsmTJuPm
	0gel6IsCG1nE8O+6eTFk=; b=oVDzu4kmJvkbp1kgxpEBgvLAwHbYne/kH05R8zHOQDu+X1vvl8
	K6OLGTVZy9c8MmHLiadsVkb/B0Ip36GgBwXtGapKumWkbvVKRyVnCLgGJYI9G63Mzee73EzYaR8
	wjZQGDZ5JGOHgk1GndXO+D/yKajkzLtgLJUDH612bsrFsrG5M/BzJmG3wnIZ782bJgZtbOCt3C0
	AQNnFu6klEuN7BDs/pI9W6V0S8FXV0JAxmd8CrDe7zFF+yOLRg90SgWvjJggWaO6XVWhgOS3o9y
	1cK6pWhTJxYQjXWraPleBny/Wh7bM1PZOed5ynxwqRSD2EPG8w02/K6t7ZOUnVJyDkg==;
Message-Instance: m=1; h=sha256:OFTGw/K3/G4M+Hun2gfgWtdyvTvR8xDKhpW0Te2/
	7PA=:79I8YH0J74ukavE7lBzbIdXugtL5+tD8nGZTAipr1NA=;
DKIM2-Signature: i=1; m=1; t=1798225317; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtl
	cm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PH5wb3N0
	bWFya2V0b3MvdXBzdHJlYW1pbmdAbGlzdHMuc3IuaHQ+,PGJhcm5hYmFzLmN6ZW1hbkBtYWlu
	bGluaW5nLm9yZz4=,PGtyenlzenRvZi5rb3psb3dza2lAb3NzLnF1YWxjb21tLmNvbT4=,PGRl
	dmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwu
	b3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PHBob25lLWRldmVsQHZnZXIu
	a2VybmVsLm9yZz4=; s=v2-ed25519-20261206:ed25519-sha256:lFS5r6lNrYCPDjr06Eih
	f3T7K7UonPLAguGEes7oPxEAP0YHTwuJAfYGYDFijVPhbOX+M40a6/gtvf+DrKloCg==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABIcKjs=|v2-rsa-20261206:rsa-sha256:gVeOH3iGtvZsUcUQ8umeC5tXfDOr
	ioBIwLh3DB8GY10n2MbXbHCruQOytrDeMBEEbhSZJRUSXTb0bszKrfwDwf6dlovwXSrLO0Bf
	oOnzwpTzybERtLuo1mFUUqc7HeK4lyE9O62CNIdTJanHAgEoUNiWX8KCO+TCpmZKVdFlrP2o
	1hxgGMuPX29FT71q7gLRpKvNj9M0/XjP8pQ8/M/EEoTmOCsfMGy5jfm6mIHh8SxnvEHKWh0Z
	8ARPLROn49rwxKjvbj8oBLHgbrSsXG+WcOGpLVfTIfwq5vC+P9nwvmoBwfO7/WqjCUpPc6eL
	PjCmzEfX67uDsfs7/WuruSN/0A==;
From: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
Date: Fri, 25 Dec 2026 20:01:55 +0100
Subject: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy A20s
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
Message-Id: <20261225-a20s-v2-1-bb6af1d21315@mainlining.org>
References: <20261225-a20s-v2-0-bb6af1d21315@mainlining.org>
In-Reply-To: <20261225-a20s-v2-0-bb6af1d21315@mainlining.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798225317; l=754;
 i=barnabas.czeman@mainlining.org; s=20240730; h=from:subject:message-id;
 bh=79I8YH0J74ukavE7lBzbIdXugtL5+tD8nGZTAipr1NA=;
 b=PwGfKVKhYBDkE0rbuE/MmBBxR/AG5po5+ju/xAZ9ZcRCc07D2cJNQBsuwKENpgqlLGvGgUUNz
 pE1NeLW+6VIADleRRhRgmffwhDPcfhj+HZT7xOq52a3j+Lyh+cyjET+
X-Developer-Key: i=barnabas.czeman@mainlining.org; a=ed25519;
 pk=TWUSIGgwW/Sn4xnX25nw+lszj1AT/A3bzkahn7EhOFc=

Add SDM450 based Samsung Galaxy A20s.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Barnabás Czémán <barnabas.czeman@mainlining.org>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..136a8442fe53 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -989,6 +989,7 @@ properties:
           - enum:
               - lenovo,tbx605f
               - motorola,ali
+              - samsung,a20s
           - const: qcom,sdm450
 
       - items:

-- 
2.98.0

