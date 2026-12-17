Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467403;
	b=vJJXQidbOmeTCzBaKcQ1sAf5sYOIN9yD1RzwcTfPHryjMAxpaa8bxkDCT62AtLsfJJtc
	 wbah2ib9NPWg8krtarTLA5Z8mDxeVEbABlxVvra0yJA/m8yBfuXiVYxtkYg+9v/0F8myU
	 DAHL0IdzlF5ze1K5SZjJcSgUhHP3vUG4yAqyuaXmhSdOz+9IbowujMINuuRxUqI3h4cx6
	 XZAH5WDPOoxG10tvJsX+NgsOxIO6PbfxHQqn7uS/yIpxwun1SNPT+gOsvd2bq8KwSIzqY
	 1MFiqgz0m+lOD2uPNHwWVl4X9mXoMy82ImleFlYeSWTgVd2CfeRAEfmO2fcvLnpJzfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
	b=ufupgTUWRV+EUFf5VCodUMTyxUFG/igzCiXeBsBO9Ba6CN5X+f59oZ84VPuCc3OGxo3c
	 JmqSRajNyepc4jZh4+7/hk+laIu+65nu1jl+IStZhQGlPyB8UjuiBF35EjsVU6W2zBWpl
	 SgDHLl2hYdx7XcRKJwWAMB3hrECKBWP7wvvMn12EOeAUVUruIrcFOyATTuYUccSAQkrjU
	 LchFKy4ppua8/yLGiP18RLLifxfC/sSB55DfiPOYSQzobf5Zx1LE5/ox+6HeaH2U5JxXp
	 7Ywdgecgh6xIzbByHIMmQFKAYcp3tb9xw6Txbw+buaUe9yvjj94X2Ix/udNY70Wwdrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWkDVCC;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E97606A329
	for <phone-devel@vger.kernel.org>; Thu, 17 Dec 2026 00:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E97606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWkDVCC
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc28257948so1666445e9.3
        for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 16:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797467401; x=1798072201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
        b=RnWkDVCCLkR9Q10KUbB8HwW/SbSHeq5/ev5ZTUTnvwpcQAz+iI9+enCLJHvYzokMKJ
         a57Q8sW/zZ9LucCsNkv/8k+Ur+oD5LeZf1zrpVKOLMR4eCgzZMUdKPaUzRe/y9llIrBO
         kT//4wOlQmcw/nhos7rpS7x+VqkUlBAXQqX582aUiB7WlWpw/0LYp6jZxzfT0b8lzmOQ
         J7ft5TnHLmparfV2LTIZAT6LCWD7u3ncmSaJAT+dofXt4wuTLmO/+IEVryn4eZ0Jlp9l
         kzQiH7viPyr6s+11Z6Hle4sy+cDgYcP/RGfo0+msJJvrOnmKOUXARIeviPCOu7ijNCzb
         YQ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467401; x=1798072201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
        b=xEtEhEf1dP+SfTwc87Rr0HPFsXClIs811R/3pDNpUYpMpOD2Wa55BUORpv0r1vcJgb
         WWDGb0wh8/JMTXTn94O/mAQWA3KckQPGRxl2fMLvhLUxVCWH1VzIjUo1zDuccyqPkCZj
         2kQ55L+PalB6S/yTgJET7cHS4AFc0fhvX5w7LXNmH+qCo/0R73VzNqGvtPM1eCXLpuBf
         43JNMjA37W5QsDgmVYp/FQlDPqDG5Z/f41cyRbzliF0RZcPFioRFWFQrnTiG8e24wtEP
         GG+xlOaAP9TQPGT5x9qFWxgnkVD4m1oOvwYzutLmvm5XwogultOhoWBKyYVqPnzq7dAW
         PPfQ==
X-Forwarded-Encrypted: i=1; AL+hErHy2/UF6hSeCaJKhxsZ3sELOUKSNbphK8Jx3Rx2w4VvA/rYXvakABXaCk7wZzpDg+pzRuwE+YaQm7ARMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlGYxlROiLWmvtpnOGJVkWh50ePD2N/viepjvvSjbk4YWIKxeP
	hkU5smz4uDbB9ljD6ITosGqRPsPLd7zFxZomtbBoT/W7A04EM0T2akhb
X-Gm-Gg: AZFdTZe20zreX74LQVrYWUDeI6B/eox1jMpV5NIu1sD6O3GxM1G9IcIM1cTP6Eus5tQ
	TedMpBgubshg5/4qzBzrsV36VkrymjuJSIebLzRCYdGYMY2OaMa4sLiUIaKaqRzQ5esVamADsyl
	CNUIhXr10oCsO1dAsbbYVY1oqZhNMM5XmvYr7ylEe1bR/u4oOJrUmXIu2beUZZFi4IPM+/zbza9
	zzZucBsAz8OYYWzWG+F/2C1PVyk88DjDRYke9tv8vJ/rX7p47h018aMsEcLO69VbXOFODhkX1bI
	f9bP5BatW9reWXpTIW/MhSujwGSP1Qb+PLta04QqxX5kDSMoxzV2s7P85XFzOl7yQ+6R1aS1+Fd
	YZCbAcys9sxmALWjZKCXPnb2qeZGRhN5toGxN/AKvDglPRXRIggUgyR4WKx8AoxorWW7YzEPrPV
	MjVEu0gNZXXJpLwk9uK+pGEob3XolvzVH0P6oM8oxe9f+LSu/nD5z1DRMP6/G2XF8AeFOsxpYcS
	Rv4tIBCGr9R2DrDOac3MqSFhX+7fnee1WwEZzTzofsn6ZfuIVVjvwFANGJyJ4BZe/dp7iO2GzML
	8w7lggWTBv9ohpXN728Lv5Yj9enNM5ICawvMYrlM1P2L6Daf620totUrCoKFG7CjT4/6V4w9vmY
	Lw5KIrm/V7YU395KZdXmWggwt231lKoQjWUH3geJV+g659qvsNGclKc05
X-Received: by 2002:a05:600c:4f4d:b0:4bd:9129:6750 with SMTP id 5b1f17b1804b1-4bd9e0dbf05mr2570655e9.23.1797467401494;
        Wed, 16 Dec 2026 16:30:01 -0800 (PST)
Received: from DavidArch.internal (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm234991625e9.4.2026.12.16.16.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:30:01 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Virag <virag.david003@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v5] dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support
Date: Thu, 17 Dec 2026 01:29:41 +0100
Message-ID: <20261217002944.2283070-1-virag.david003@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse the
existing Exynos glue layer. It is also compatible with the Exynos850
variant. Document Exynos7885 compatible.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
This patch is split from a set consisting of DWC3, PHY, and DT patches
to support USB on the Exynos7885 SoC [1].

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

Changes in v2:
 - Use samsung,exynos850-dwusb3 fallback compatible

Changes in v3:
 - Use an enum with the exynos990 entry to keep the exynos850-compatible
   entries together and keep code clean.

Changes in v4:
 - Split DWC3 patch out of the set
 - Add Reviewed-by tag

Changes in v5:
 - Fix the accidental reversion of v3 change

 Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
index 8af0143c3e47..25536859e5dd 100644
--- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
@@ -25,7 +25,9 @@ properties:
           - const: samsung,exynos8890-dwusb3
           - const: samsung,exynos7-dwusb3
       - items:
-          - const: samsung,exynos990-dwusb3
+          - enum:
+              - samsung,exynos7885-dwusb3
+              - samsung,exynos990-dwusb3
           - const: samsung,exynos850-dwusb3
 
   '#address-cells':
-- 
2.56.1

