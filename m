Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640105;
	b=GYGMdXr6HtKUsCHgJdxDMsvaygND+6+qRRCS7OxcH/qLk0HzR0yXicn9T8JSseniC0U1
	 mWCo4kbPzdKLLa5jzJTaovyLg+fFCMlnlzpXmwaB5TbjXZpyDXFR7guHX7aLUnrEkK8k6
	 B6/E7LYWV+9Ze/NV5wcC0YCOWEtPbeYBV/xOUm7WBaVE2av/YgApxHna3ZN81giDMpibg
	 u+IiTflCO3w0uot9zZKuS9o1O1BoGeqRqrOQn3sYYngAmB2dM7hrojZBFF2YfNW1kPwZG
	 Ho2zrGTsY0h8qCrgJd7H9DxGhS84jI2Yap2BU07waJ8CPfyR2aPyRpR2T44uInyrUZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ubR3r2B62tpWirSRyfggmzUrJjx8cIzFa/23NhxvHPA=;
	b=Zd5i9AClxZEe2+gH5GLuQN1zX1MWYt70Ex6clLBGDoWV3lPl6+xgjimw+UzxFfBCDYkn
	 juZstnKEeN/TdW8EvDRpxZPaF0hzg4tSaHLmFt6guNVU1aBKsZsiooMR/c6dd5pWHytxW
	 +4tYIBTkUGo1utDULOi2flUIJvKzX+U2O227WnHSshj3tdo08lZ7KkiglzDFACl5x9Zhf
	 o7qVJuj+FH+kmOfsv9t8nBgk6yuN0zrI6uXhxLTQi2A+6y6upa6ErVSgHFxdbQbAP5NYi
	 ki/LX8yj8Iuc6ebIJEuwyjwnxzvP7BaOd8EPrV5kTLWuu1wQtap2diJ9lQ/2wEQYVaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4H8HCjz;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE3D606A68B
	for <phone-devel@vger.kernel.org>; Wed, 30 Dec 2026 14:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE3D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4H8HCjz
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab8092b33so11023658eec.1
        for <phone-devel@vger.kernel.org>; Wed, 30 Dec 2026 06:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640105; x=1799244905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ubR3r2B62tpWirSRyfggmzUrJjx8cIzFa/23NhxvHPA=;
        b=a4H8HCjzLUKToRA3spZqLSZYYCbSzYOWoSjNkr6drabWn4aolJWdno7R9aqTsuX/Ni
         QhaUXj2hvXnd7uvsIakPI1+bgb/cSelDs6e88FaWwzonCxBlGdoVo6tBmyKcmD18151s
         enWfX4OiAg+GUnz8LhphsnimJmWS/6sY7E2WQdVIXD1BgrjeM3vlk3QhOBW6kx497rFM
         LxqZAqfnG4MJbYUwSVH7+fw4x9MrqjT8q5tuu4uDmi5BGvP4UUOw6Zlw/t96HkMWtTnC
         Jh72iNRJTggaL6T93oxtK/Bp52UZDOuyqOY0x+rMBRTlBUNmDYdl71ZPiVBkZ0cEvwrp
         6x+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640105; x=1799244905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ubR3r2B62tpWirSRyfggmzUrJjx8cIzFa/23NhxvHPA=;
        b=hKN+i2ObVTy3U1PUACqN86iZyPFr3ji/ww9hlgiOiPQqun4EvqDslEiKYVApc8lVBF
         jcYaIq+yYKZQUWUIJcYMp9monNjYQVirXoHxGaA4Fy9W86nPDz0qxY9I1NMx71+mU4UY
         WyYIdboNkaloChgclW3yVqdSn0KU+BxRZQCF3FLJfwDgO4bQ0jCZyg86PH9VFKiX6hSy
         LCPJDW6ppHoWST0kAJpesROga2dAlf8eujIG5gwFt2pzCoytLtmgslEyCPVnmVRNrH8b
         EI2QbCjq3Rw8CqvoJHUkSa+jHOw1sQvzfzvN5RQl85ltCcF8YbTDqz60Mi2QxfkN9JGq
         Cu8g==
X-Forwarded-Encrypted: i=1; AL+hErEyEwAoUp+yGFUa3ywiXkzWqUzqFyKiIu8irpmxdYN1l+lFfFst0ioyREu7wCHAPAralab374RWtPoYPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFYDHD9zCz0ejquIYzrjK/X6NQCoRwjwoSUiIYuz1PZmK7rV7v
	UKF4fQ/fnlKXXWhTjSIn6p+NSNDoEQtKziGfYgMX4FywqGfelZwqrE6I
X-Gm-Gg: AZFdTZcGf9u4zCKauM06lQ7xDcodnc50HB8595VA/XljlNE5OUzrHSHJ1LVpAapeo3Y
	dvZy+yLjF3p0FlG1ZOu46eSRG0ax/VdKZuiKW2OzzTiBIyeF0CXJBEeHSr9LKywquOW7zQUKSX/
	oJJEBFQ922RgjqrkbqCPcwIpHvL5MwmNpp4fPd+P8sZl+YYd5WKgWDLa1uIAI5fTXalR6XWCMa4
	7wzYh/L4w0FM3jDqM/SGriCpZij7dK0Y+O7sqPyZgmdVJF4KZ3P5th0518SxlmPDHPjGn77PdkX
	EO3ZffklcjXTjEWHtLrTfxVC+QiiDDX4BzMSV0FLJgNbfGbHDRi+JRDoVbnV/yJRLBj2jhyxJPf
	N0AOgnJRAEm+h4qxiCUZDwVz9Znq4VtTphEP0CA14Op9Vtt0yEc5MKWspWtGflaiQMbkVKnuCoQ
	69jhAbQO22KSYLTvi/SvTwdVigSLcLmhepjCwtshmPRX4AudUh1GpIh/bV7HlOXlUiK4Tj6/KuM
	rWAPr59395ew895IE4NWetfWyKWqqTNO4ye3SdGY2UBlGYPslGZXojKRxi49Gdy09OE99CkrmEJ
	ThBxWKw2t4a4SWoZ6dXaVh/lPid/WtJknKGCtptVO1M1Q0TOdvGo1T9mMgU=
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr39703640eec.3.1798640104528;
        Wed, 30 Dec 2026 06:15:04 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:04 -0800 (PST)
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
Subject: [PATCH v3 1/5] dt-bindings: media: dongwoon,dw9719: Constrain sac-mode for DW9800K
Date: Wed, 30 Dec 2026 19:43:59 +0530
Message-ID: <20261230141404.155589-2-123v.mathesh@gmail.com>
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
Content-Transfer-Encoding: 8bit

DW9800K stores a 2-bit SAC mode field at bit 6 of the MODE register
with default 1. Constrain dongwoon,sac-mode to values 0..3 with
default 1 for dongwoon,dw9800k and move default 4 into the else branch
for the remaining compatibles.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/dongwoon,dw9719.yaml   | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index 8e8d62436e0d..c87eae9ae22c 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
@@ -43,7 +43,6 @@ properties:
       - 5   # SAC4 mode (operation time# 1.20 x Tvib)
       - 6   # SAC5 mode (operation time# 1.64 x Tvib)
       - 7   # SAC6 mode (operation time# 1.88 x Tvib)
-    default: 4
 
   dongwoon,vcm-prescale:
     description:
@@ -69,6 +68,25 @@ allOf:
           maximum: 15
           default: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: dongwoon,dw9800k
+    then:
+      properties:
+        dongwoon,sac-mode:
+          enum:
+            - 0   # Direct mode
+            - 1   # LSC mode
+            - 2   # SAC1 mode
+            - 3   # SAC2 mode
+          default: 1
+    else:
+      properties:
+        dongwoon,sac-mode:
+          default: 4
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

