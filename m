Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640111;
	b=XPj5Psi20Unsag3DxhDPwpHCmP7NDOlVnpClI7/P4ZB0isVfPM/sHpSa/NVDPC0ngb4t
	 LbGffv9XPeEXWyt7X3k+QtNNENgyTOcmpw2Jp+Qr0VBbJOztQW0df5+gkdtsOQ5PGGvUs
	 N0tp81JRczVQMpJvBSwVawaNYxAvvVplDi349e37cIm2Y0ewfoaQFQaTwYbPgKZbJI5BH
	 7CiAJrfUIkrziY2/mzw58P8RdPSLjUP1Jm7GyjPtZr8udLPfWwtzSJfkCYbIlNVGW4LK6
	 OxSNcyxARX2rxqQ5UsAXb1IeRfxjXSNI342F762MstmeA7NedPKC8mdVeI9TKuSYzrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QJs4UxsTeIlKyYA5sM2V2SS9O88YTbwtWvzAVoCq5lA=;
	b=M2Z8krsQQUzSO38gr4aNmbLNkSZ31mV1kSqMFGNYU6skGrdB7vuwamjuGFNm3qTJXwrT
	 iz70Ce0Fsmh0wJyA0KNAc6bQ/9zN8dghHnXrCpYMVyrPIqZLWzzH4m+GmGcoevoGDP+pZ
	 qlCHl1XHP23lQh0jzellDL0/E/3pZA0oOprdqnen+awnZ3dE5WPkL/LD4L8nzfzwbg/3o
	 M4ClBUskMcwdrC3C9OJjAgHgBTU8VtBZfaTanp41cwLKgiG1qrquqgP/xtgbY8UsAbV8m
	 trBVB36Ye5IWrzdet4ckaXJOfYNSGJUYmwSLJbuW9PBPuU7ypLN6yBcyQfV2eO+id8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiXbAije;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E160606A682
	for <phone-devel@vger.kernel.org>; Wed, 30 Dec 2026 14:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E160606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiXbAije
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1e1a25c75d3so467683c88.1
        for <phone-devel@vger.kernel.org>; Wed, 30 Dec 2026 06:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640110; x=1799244910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QJs4UxsTeIlKyYA5sM2V2SS9O88YTbwtWvzAVoCq5lA=;
        b=TiXbAije/2dbt9wYO2ZaFW50mA98+YSUL/5FmkzUUD3L/FB0X/8PeYZG1eF07pVxzz
         QkyAcr8Tw+2Kv2rkCp3wTq1qZ5keSZkY4pOlWQA1WiPmGDu6BBE+m1Wv6k3oIYMyIyDs
         n5gfbExl/cbTK6Gww+kqSV5EJvNX8DCQSzHd8jA7x68IzgZ2uliI6pbMdt9UVg+2oxTC
         S8iBbUSlDrzluEILDSiSgQsgYDs3aWlcojsqwQmu8M6S8u0yEckxmG2nibejtk8+qilP
         GBx/PJAA/iCUcd9PIq36svDPEpp5U+lnRz6BkGMNDULX55LYKgWGdmeqN/9+A7LgF0AY
         5OXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640110; x=1799244910;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QJs4UxsTeIlKyYA5sM2V2SS9O88YTbwtWvzAVoCq5lA=;
        b=V8E8oDbrEE+hEisIfeVEpy+v0HQZUDEokni5Qc0g0UiUg2ay5aC04ihthQj0ABcgBM
         Q1y+mUysugnuRhQ9RYyFQKx2ACLBM/K4m/ByZ7H57LRwVw8caK3w+6kI5FM424Cehf5u
         Qh61XBJaKz0COL81dMcun2l/OMRLKu/5vDdvnVY2l0wKXvEDv5V09vyXTg22X3h+5rW2
         NLpg+UrnJehgw70xskKlEpRLh6BMdm5yqphRCeipFl8/ZpMqbHvlvjCSJoNNd6A5ck2A
         W5H7R9c04S2iXRFSt/0YGNzYMBp42/w+ppI7ypgLQf4LGCzGEFRHjilJjdGXPrHkyKyu
         ig1g==
X-Forwarded-Encrypted: i=1; AL+hErH/HTR0mN+QFIR8Tq8lN+pp+Wl/pZGubble425Ba44oZVU7Y2oD345i2+1nec+QjTmT+Mii7XaHWGitzg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4Tc8wPqL7Jp4x0dOHosAay78INz/o46ISrlSZHI2lp0LRXe5b
	eq9L0IxwawucibcveDFH3QyZKkrx9+ZtoS5/U6+TsTsANMlzWVyU+dRG
X-Gm-Gg: AZFdTZepXC/t67Jb2PjtO+0RHbNsZxW8BWUA9E+RG+DNbgSJ3NyxZt4TCJvt1L8QGvl
	cCmRMZLsMREJ00l9kvwYLtL9abw+hO3DFhzqmoNK+ecJc3+D4z+jDK90y+wMMbsoLJNig+YJ8O3
	iYBWITlbqcgSUHn9+2fTJzy677AZh776MQaiqnyBcyTmzkr7yWusoZ12CdIqAckZEJSgs6sXP1H
	/nuSWYZFkKrOMAi2K5aFT6BzECWdoH6szcrP3H/GIn/RR+yLleM7+ttfKygsfzgJcx9SeBxE7fq
	GTdEGK/4IjtYwkLWZV9sz8ojJZLIl76rlIwA4uSJUAvSFrSNZd9rfyr5V/qhIFMgftUoftfocoa
	FVWvYErTIvLpOaSLFrixyTegTOiN+WpHYCpdeP3TlvbwKp+KIV0XYnq/w53nGn4F+toJqM/+oll
	7iL8WiuM7O9edma52rPnhK66xcOPc455+BjMxYq52rNTZChrbbwL8CQoLIxNlacE4D8d/0le09o
	kADFmH8MBJ7IAWgKp3Djy9vclJkV1n+XmkfM6eIB2JTIZPCnieJHekpLNKYk0j89ZfmNBjYhw/K
	1ktBidu4rXcw6Hl5n7NfJxmlpPuVuPC9E5b+Pp45VIkEk2LstqjAd/sO2YwNtC8JL3Rip+C6zgB
	Ghvq1
X-Received: by 2002:a05:7300:6d23:b0:38d:290a:a201 with SMTP id 5a478bee46e88-38d290ab644mr27085956eec.5.1798640109910;
        Wed, 30 Dec 2026 06:15:09 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:09 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v3 2/5] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Date: Wed, 30 Dec 2026 19:44:00 +0530
Message-ID: <20261230141404.155589-3-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230141404.155589-1-123v.mathesh@gmail.com>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the dongwoon,dw9800w compatible string for the DW9800W VCM driver,
which is register-compatible with the DW9800K and differs in its default
VCM switching frequency. Include it in the existing DW9800K
dongwoon,sac-mode constraint.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/dongwoon,dw9719.yaml       | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index c87eae9ae22c..27c2ff4e545f 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
@@ -10,10 +10,12 @@ maintainers:
   - André Apitzsch <git@apitzsch.eu>
 
 description:
-  The Dongwoon DW9718S/9719/9761 is a single 10-bit digital-to-analog converter
-  with 100 mA output current sink capability, designed for linear control of
-  voice coil motors (VCM) in camera lenses. This chip provides a Smart Actuator
-  Control (SAC) mode intended for driving voice coil lenses in camera modules.
+  The Dongwoon DW9718S/9719/9761/9800K/9800W is a single 10-bit
+  digital-to-analog converter with output current sink capability, designed for
+  linear control of voice coil motors (VCM) in camera lenses. These chips
+  provide a Smart Actuator Control (SAC) mode intended for driving voice coil
+  lenses in camera modules. The DW9800W is register-compatible with the DW9800K
+  and differs in its default VCM switching frequency.
 
 properties:
   compatible:
@@ -22,6 +24,7 @@ properties:
       - dongwoon,dw9719
       - dongwoon,dw9761
       - dongwoon,dw9800k
+      - dongwoon,dw9800w
 
   reg:
     maxItems: 1
@@ -72,7 +75,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: dongwoon,dw9800k
+            enum:
+              - dongwoon,dw9800k
+              - dongwoon,dw9800w
     then:
       properties:
         dongwoon,sac-mode:
-- 
2.56.1

