Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704852;
	b=bAreaTHiseWQMGJulMxZEl58ou3HEriVWce6au7/ckpNS1FzL6k3qK5sYNuHW6Komv32
	 PGKK87JZW+PNKcytPrwN6L3lJI31EmrVqKUIFkfmzoYJ6wHO3yo7uT2KitW/be5g2HbuK
	 fvlStdEXEfgG/MK/gR8e/XVX6Sxy6D16rD0Jques5OEMh2LS7GbpDhMRsYlaap0p7QrAK
	 b6cMa36SXdpupjhqMTNixgd1yJ7aMsFbj0tGvuBszcTfq2S224slz52CbwlYm5hpMvLJF
	 JD5tOvaFIyf6+XBa6oy8rBVyBT3sYCW+W680EN2dvgZP2RKDwFBnd9st4EzjCrdB9mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
	b=FQhC5xLXXUrYtoQ7OrarEzvHFlFZv2GIzsMI1PMryPUyEc4ZT89w5rqYgpu6zKhBIwpC
	 SuJIWv0BrGutG5I8pOIFhSnmJmLktsUtLw1JAs++jpEQjjaqoaOa5dJP/g47Iuv2UVIQt
	 x4aKUVx90KSiNJKVgEM6Ai04ppSPZeCU3u4160nqWKdk4nw1TTj1Z+FyOvXZc8XnVmTW5
	 7C0LPRbb1acS6WGsQCmbAtbpWiT93MFvJk6MyNuNMJOc4O/UBchAjUbTdUV8Ux4AhlPN/
	 OiTkwPTXaAvRoCDxFAyASjZDwOCwt1T7SEql/W+xcmRv+XI8zLpqg82rR0pFrfI6IZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=g6nqxAKC;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DF7606A6AA
	for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76DF7606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=g6nqxAKC
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso6745258a12.3
        for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704851; x=1799309651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
        b=g6nqxAKCPWgNKDIh8rTvx/CMypwMSLdxLRnrdVbX9OIvnzk20Sy5VbSst4OSDoLFQf
         TOJUkrLgACIz/oEerNWnKnw35VnHnBBV+60s584xjLP3SQi1z+AdRHRlYBv9H0IdZQhI
         T9IBteXJZndjTeXeKBHnOorj+/gAhhWfI9Kc+OeBpMW+SQtIlB/0OiE65qEf32vrgxyE
         owSeUZpP6MurUHtTyn1doW4eUF0S1TFYr1uwUa9PoW3k03v1w3INqc1dBGWKO+xh2PXP
         dhJsDUk02kSagvZPe8h9D3i04u2h/bnjludFJTqdSLft+4Q1Cnwwre8FuCPEfeRDz8fF
         3MDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704851; x=1799309651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
        b=r0Bs/bsZFPDwdbqt/5UWYl98VaYNcZVMtjZAPqF7O4xNgTf7qlU+OY2W35F6aVagpU
         y/D4/I24zypqp1FSiqcwpDz7+efPLAW2906EhhiG6w6YhQlBNsT6ew0DhZqIxLGii+/0
         mTUtcJFOckH7qu2aX6U2f0uoioGhALiL8JzkvfZldah9FklEYMtC0A84x2kQnRqbPbIH
         I/D08b3bgdFvKurJ28TTFnJ9Y8BYHfh1xcMfxNYjaSGTwzT3GLE0KAC5/4x8bSCJUVWU
         P7s+bPKk2yjBB4TB6yigWt/QdKkr73RApCQotGYUacLiGeKWEkbPat3cd9g3xAZGwdVN
         +FLA==
X-Forwarded-Encrypted: i=1; AL+hErFh9/+GT8xG3/qOgXGOeQ9GqmMv5LJm8mr7zIE9GgsHLuBuHejh1pTJrN3mNfGPP5c5zARSUXZEVKQk2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/bGLXiTeQStr5Eaf0Gpjs7vuDvVcHgYpCxiXWzoQAtrTWaXsc
	9fjbya5vzsQLquZKbyN+r5e4fKF+LcyqOn7LcDPWHxJKOWS50GisxHDNvAoG3HJhjw4=
X-Gm-Gg: AZFdTZcFKj775MwU7A+RW2jXG2Auv3GeaKz1kR2DwdANf0aoLtqwllwOtTL8DRPe+bW
	Gocziu6gXQlq1sdBD9pFr2CKMMOKiLiE+L/w7v7TGRfOQBW/wAXcwaa+pMUxUzeA+g5npe4s4wb
	bk++8g3/dbUTAVrgO24Pgil00558Y+nA43vW2/Y3HBJXVf0dOyBrq0xQ2Cvul3mb4dXGsabuud1
	MoHtzS4L+igRM6qhHVvghdlaw4uP6tw/DUlAg1pw0bLUdzRr353oNsJmNBB/2TJTrcrPLI2yHyf
	1rZxwkmRa08e6EchKaieKnW0BA3qRQR4mp8nVxeWH7PORF6+CR+vW+DSslVAiGAvK7gnb4gr7Ah
	Cdwygh2Ls7btvVii5nfb2I7uTI/BBfE+MBLLl0zplj5Gay0vj26vKLr4zDMAsxyotiHhjqpfDbg
	s7p4pDqYu3QkUxk9BfA3pDcQnDmUdnHj96GhAGvpmOweRTUqrprm6OVQ7U8S2cuOOt7e3pgHQro
	VRsHPL5kWk04vnAQehpD2lpgOJMcqg9pkYwjLn20gadnR9SYUxBgjo67sfxRtq/yLeV7bZ3wn/A
	lLJaFkS1eWGvAAnZMhkx7XLDphRtRos2kocdYi2rBSafG/P1meYiigjTelpwzC+l+AnR9fxeXVZ
	o7BZ6zoBueiGIr/zt0ahM5x3tSq00CRD0feOGAom2ZJaZglYooogvCLE0FbcmAGwuvSNiTDcMEI
	r763QfrP6Dtx9puhzn
X-Received: by 2002:a05:6402:a552:20b0:6d3:78fb:1967 with SMTP id 4fb4d7f45d1cf-6d378fb1ed3mr11416278a12.2.1798704850964;
        Thu, 31 Dec 2026 00:14:10 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:10 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:01 +0100
Subject: [PATCH v3 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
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
Message-Id: <20261231-px8618-v3-3-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=888;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vEtV52/8F2sIlj/b6nF2o5Ncaqw2YKh3e4tsnIC+U1I=;
 b=L4SGe7MI7fpp9dvhgpWfnG3T1dLx/2fZOA7tk+kQagjzh1VxUTgQNDVbT4FPnzAGjbDd3XA1e
 O48CzvwgrdjB/TahtDNCDvDcKgODOjTKsUnf3YJn/I4/sg+GnVbJT+E
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.98.0

