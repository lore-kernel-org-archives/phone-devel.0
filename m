Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611993;
	b=4EXzOpJH+fp7KUjTsj32vguFWyd/EHuoGeM86rZAlnCzcL7DGQyVjdhovxSlO94ht0T0
	 3eU28kuLRM2sahV7bBuuTAMYEb1FyzBZ+uMkb4WXtDIO6yuw0tYP1uOO3SWW7+gqdfaFm
	 W/YholXQsmVTB37HmmWWPIdevf3OBqnYdOqKYV17eNBOvFb2wZDN1Vvl4Ct42SIkHws5T
	 HlQZn11CfskxUQnfGo90ti3NqLRPqwk8d3oUcpRhuidRgVdfcJSJpg5S11szs+OY+0/3H
	 WL3PSg5XUuctqExiN1LiS2Ok9QlM0Dsy3jaWuDq5/bXKOHuhmvihB+ZIkc3biLP3gqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
	b=nYVsUolGL9xUmHQFOuYcsxiSZFORA756PvEnDtPeaiIwavVGdQlAcy0S+XbJOf5Mno4F
	 Kp/XsHYO90bAPKt6vqGe7Ed82VeUvRPGh/wNMlJrxoFPvSheODCxTSl/xMjgiA7jLZZvU
	 NuHM4Erfcby5XjFimYBJ5E8wEplSEvuuwN1n2ZAX8W0eQvXlHle/V826B/9xpQGvvOpvc
	 U8iROUlb4MeuT+X928TNZBVTO2W1Rrh8RCWDEoIazlr0brGRZJeYljGVG02qkBg9G4kSD
	 tJbaFFDxbhE7Zc1E6tG5srlmW91IGkNISq2DKbua/HvWArV7lC3rtCRfvl7aL6I0ngQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=KaIqpOiy;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46FC606A333
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=KaIqpOiy
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598afac7ebso66623666b.1
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611991; x=1798216791; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
        b=KaIqpOiyEbSsa4T1cBWttmepz3B5dw3STlCSDHFuv3f/Ftdjywq6SvnSQgSi7Khglk
         s0omhT5y4JVDX3iFiZYKUys/KOl1GjeD5MyJb8qYkA9uhIK3HuJjd+Wh1UiQP4dpkdf9
         gjf9T/CVxRhseSSsuHrKju1cyuWpmSCJNxwAcl2eq5Ju9aDSh+VY3GO9kGLAjAUHeykN
         yGEA9LHNaMkFCYRAKnHX8LMG6KcpN2ATb/52GC0Zk9e5yjOVqctY9OW4uu603UQU9eXi
         02VhzPW0DvEpRRq3iIBKPGWm9nAs1bylporHib11LiJeqk4absBqLbLJSga1EDkB95F4
         hElw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611991; x=1798216791;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
        b=so5wjdT0yXVpOJpVfP79KS1kWEsOrD0RsVhDOizW9FUGwJ8GSalY3+3H8I1yJ7A3xl
         66gMKhV6k1k8YKRbbKt/dW/Jx7C+Jk9paOC6UCQVQl6GGrOqlF/4DTWrYDukrqQ/gLcM
         SWchfG8zeCiBOuLf12LVo6EcKRMvytADx6D/0hUehR1rMjITVz0sOkotedSe/0VzXGJZ
         YVRK1TfcmqSB+hs+k+5muD2kW8tjApuzImxqix7UnAibC3odq6egWH7DDjdZH/zcZ277
         bYZPQIco76VCZpl5cs4iGiqD6PGa2BdwnMcVfBLr3x4VV+P+A3uAKzyCwMiJaOM2+gX+
         TCZQ==
X-Forwarded-Encrypted: i=1; AL+hErF7IUHlz6Ouh5yTuP1DGlN4Kh989+nKhAQq7KP0XZaoM3SzZL6le2Sw0LSNIEYs5ZMYN1lz7qJ2Rg7ykA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/E0Aj6X1k0w/WvKqX1Dn9fqu42SC2O8I1F9OKpFWWF+4P0pu5
	YHg2WtYdkv1CC9plQvLbhnvuJRsy3pzWwg2h2TGdz7LPcDKC2EiTP2LVsVryRM2MEk4=
X-Gm-Gg: AZFdTZesj/rKF37lXXrxp/368odH+ggZnOmf8ObvxEv6Y7eDvKEvk9tVw/nH1VDXJ2Z
	b+332g5cN0KO1fGPuaHQkMD4yNNXdoOm4ot4D6HBVYD+FHPOlpm3Fr0vYeyqITfEzvZxiykiKpg
	nhFJZ87PjZHWcj0mtvftwOkwadHTluVsqPiPgF9BqhvaMIK3PYWVq+GWT78ta2jbzt0vVK+0KrL
	SKxhpsqkz+hw2Swt7fkia2NUJTlT74EgJ53JRAoa5qNOOyfouYPEao/agemrI30Mjs8jb2V6lO9
	E2pzbLJ8A8wuWwTZnJW2Yh1PHuncOoqksz5vYzusclK8uyWSeENMME4DBcQ2Hmn2txDPX1o/Ua4
	HQpMQph6jRXRHY6lWgiI4U/E6OExBekS1rs1cAPTBEd2NRTRxj8a3l5Klm8B3e5LFuXtCePpi1T
	X5bkWR/u+AMpTS3ynHeGblPAdvuJ582OfbA9Nbt8nLos4sNDIL7seez54A7yY5OrhqPVB/7Z5t7
	t/gLyjp6XKcD3v0zSjByje3WO42TfTwp449e70XG4SsxJIFwqBpGyZdnInvIS4iHM2gYfMufNhv
	qsPfFzEnVw3B5BcMx9BH7UKz0prOf/1DzG61XGKAcLVknS1dt21/EZCLiDz4hLc87TYfjGoi+hH
	HSXrlH7LkEX9IlBiGQU9WazDgY1kk
X-Received: by 2002:a17:907:3c8f:b0:c55:92a2:9136 with SMTP id a640c23a62f3a-c56a37589a8mr451362666b.37.1797611991245;
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:39 +0100
Subject: [PATCH 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller
 to SPMI device types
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
Message-Id: <20261218-px8618-v1-1-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=930;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=ZuvFJ5rE2dsYcoRfIZO+6ep+Vr9H7Q8d6P0f/pKM0yE=;
 b=Y/H6G9mvAHq1MFLcmCSodl5O17zDU2OVi2je2e7bY2Hy5Pjaxocb6dMyOUGYPYZoRM150V6Pv
 Qc42S790btlDO7/MiDurnFU02lfVJE6NaqT8RZlcJWe4FzWv/CtCNxZ
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..05fe2b7f44f4 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -165,6 +165,10 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pm8941-coincell.yaml#
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
+  "^clock-controller@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/clock/qcom,spmi-clkdiv.yaml#
+
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#

-- 
2.56.1

