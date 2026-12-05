Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441749;
	b=n1hnDtWiXg5Q1sl/j4il895XJDbtKXEOIYkUVEqsg35tw8zqbKEsbQ9Yazyp9BbnESMw
	 yFf3d5IFCTNMx8FdOSt506nWl42x+TPTmEHmT3mOzxXPoPgXxi7IWGeyWuIueBDw5LqtN
	 aMUaBvco/CAclcthIdlRFgZ5dZHNYVRp2xNQnR2kS3JC7WbiPUPhNotCGrHQ5/8k1caNu
	 pnDHxfae6tkKBFdQjoYcN948qncPlP88ZVuQtw2iPUc/zoGJcdgaNZaBmjmplNaw4RifQ
	 b/nhwRgEKgssl0hSM7GckCRDuwDtCNbifS17BGyOhS0Oi1KUQC8clgYNDHKcDD5l8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qY0/PZZQfi9/4XkkuqusHb3N1mrZ4ZpcLQk87Yz42kI=;
	b=qZAaYORsesSqMM+SlxJfHvhoaSAkSWrdIiYg8h0PUc/WeA4DFYl6k0bkH72L7V6DUD9B
	 RTr7/bqUw3wPyXq0a9oWih0xZ/RntDkwDmqFulqnEjoGYLL66D7B2xXAMm43Dfu/Rr6rF
	 ylJgt2XnzwdnJRYrN1E1Jkc6vQIlFGqXEc2YolTr/FyRp42dImycO4z912JQ8tkKx1FNU
	 B8Sw5vxEbqV+1b7tK+frLUYl7UQhCNe9iK/J/MArcr1pABHOuflucVy10rp3XBiVTfIRa
	 iiO4tALRImbPi7KIhd/3OrTKI6qdvvcejNWWm/fAj/YJ+Fu0tmfz9dOS1dXXv6lx60Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvaMmNAZ;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55623606A335
	for <phone-devel@vger.kernel.org>; Sat,  5 Dec 2026 03:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55623606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvaMmNAZ
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a192844so235230166b.1
        for <phone-devel@vger.kernel.org>; Fri, 04 Dec 2026 19:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796441748; x=1797046548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qY0/PZZQfi9/4XkkuqusHb3N1mrZ4ZpcLQk87Yz42kI=;
        b=GvaMmNAZDS9pKPoBeLS0VwlUnesSeDHEASzmzPuP1NY++qyzP257UAFfzIaH7x/+PL
         v81PnlC7DaF0g0felDLBsIqfNAeJOBynEK0JELLQbRiv9MvS36k1FB6RmpZxxKCXhjtf
         fcl4uYL/soLuTRPLon3QnGRxFeW8DZWm2+PgOjplgXgFaZFYbOEstaQtRoYueWoegj2X
         ctEZ2SQOF2o0eXdnDcEgxWzhl6bf5U0/ELFS+7XYBwAKiTu2ZrBc4XyFekvdEQ/xkKwi
         fxGUFm2MVTyPuhYzzLnDNJqRu7RsXmdYHPhvAWetfqkINsFMIRsOFmSQuY21pWJvU8WF
         nDzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441748; x=1797046548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qY0/PZZQfi9/4XkkuqusHb3N1mrZ4ZpcLQk87Yz42kI=;
        b=olVLIrL6zB/L4Ekw7DvQeDMZVH6eNxx4/BqJtb1eobt4o2Nlfbbr6aOEWBHf/4rIUV
         L25A19vJk3jHjwg+v2AMHqtGSjtEelzUZi6K7RqhxjsR0ct+JpPpLU75tYblvAGlLM43
         /Tp1bn6Luuo9UMnzUXE9dhjyvMjVp28pjkRGyeq2wKfZrwXQkDjxXdkvYnHc9GlYPQRf
         yjNcddNY/cBOJ+xSf3PFnxfRFna7Xl8BYEMFdw3bCLTcz7EQkGBJeK5CPBnt8ggJTpu3
         XMyQslPQG5u+Zj/OEqczPeg+S8nccCDB23gc4qTx2WrwQixrvoNhxWZi6kYUi83GaBcF
         +m0A==
X-Forwarded-Encrypted: i=1; AL+hErFW+9uoQnChk57ZeJAJ4MaT1YZYxA/BqhuXQZf9tOXLNHro8pjZD1LC3SNCWFZ8PvFPQ8mIHzEUeWVsOA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9IZENor+Ikh2/wrpPpFumOxjQtuwb/+9hbCGWXoSkZz/W5kV8d
	Wj3cwhNxjs3MzZJYVYyH8INmKBr95jqWMdc2oye+/nYjXwzdySlwTLBq
X-Gm-Gg: AZFdTZfSbBUt7NIFSl7ly0on4AWgy+IZDKSkU2awz/Plmt9xBkMnTC/VDyhQo2aUemM
	eN6IyEp6DsgQBmZ4cUYoZ8htmo0dUn+8XKmmBrnxuQ2Ecc3C+PLVEQ43NJWX+wpnbBZ7IXefe33
	/6J13RvXekS07K6tNPR8oXyGhy4jDk/U10V75buNUS3BA5xYRbzc6yiu+ioGjdRNnN4q6sH8cPa
	Cdzt9kJ1t4MBCdcUBmSttAOYUbT58EBFsRF5O84VD7yifhIzftCfe4i0DSKt4wI51vm1otHKGRg
	I3yieE7IXrTL1dKakXqBq9N5uE1PCVlGpkpywAZ6G5hwoJrqXSCYsv2Cmz5n6P2J1FPNQIVXimG
	VQ/KhQi75syBYoOs6RvO7rlwkPeGT+cBj5btHUjU3koNRuthbXDzaKEst2NoahQsLjwfDmo9X0j
	ytChUbUbrlQysBDPhghCJtSRU87YplaDbB2ZDv9JYA7Gc1UeL+xNozv4mZJ4yF1TbkPQ2hTCwyK
	CM8fJbRFSvgFCetevCuCQgk6U5jBNnQ5wIt/0XCwzYxLPgB0PSHalj/leXd16hvpPuPJVoKErvw
	r9VBwdiGc+DJgFcEOQBuOtFw+GEBLVrWBA==
X-Received: by 2002:a17:907:60c9:b0:c50:564b:c63 with SMTP id a640c23a62f3a-c5261ecb86dmr276839866b.6.1796441747720;
        Fri, 04 Dec 2026 19:35:47 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7568sm199708566b.2.2026.12.04.19.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:35:47 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Sat, 05 Dec 2026 06:35:40 +0300
Subject: [PATCH v4 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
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
Message-Id: <20261205-isg5320a-v4-1-a9bb8573c064@gmail.com>
References: <20261205-isg5320a-v4-0-a9bb8573c064@gmail.com>
In-Reply-To: <20261205-isg5320a-v4-0-a9bb8573c064@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

Add a binding for the Imagis ISG5320A capacitive SAR/grip proximity
sensor (I2C), as fitted on the Samsung Galaxy XCover5.

Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
v4:
- vdd-supply is now required; the chip does not work unpowered. On the
  XCover5 it is a PMIC LDO.
- Krzysztof's Reviewed-by on v3 is dropped because of this change.
- The example uses IRQ_TYPE_EDGE_FALLING: the chip pulls INT low on an
  event and releases it when IRQSRC is read, and the vendor kernel
  requests the interrupt as a falling edge.
- The example no longer sets wakeup-source. The property stays allowed
  as hardware description (the vendor kernel uses the INT line as a
  wake-up interrupt); the driver has no wakeup support yet.
- Drop the sentence about the phone from the description (Sashiko AI
  on v1).
---
 .../bindings/iio/proximity/imagis,isg5320a.yaml    | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml
new file mode 100644
index 00000000000..4671557ba58
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/proximity/imagis,isg5320a.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Imagis ISG5320A SAR proximity (grip) sensor
+
+maintainers:
+  - Adil Hüsrev Tepe <tadilhusrev@gmail.com>
+
+description:
+  Imagis ISG5320A capacitive SAR/grip proximity sensor, connected over I2C.
+
+properties:
+  compatible:
+    const: imagis,isg5320a
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description: active-low data-ready / proximity interrupt
+
+  vdd-supply: true
+
+  wakeup-source: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - vdd-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        proximity@28 {
+            compatible = "imagis,isg5320a";
+            reg = <0x28>;
+            interrupt-parent = <&gpa2>;
+            interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
+            vdd-supply = <&grip_vdd>;
+        };
+    };
+...

-- 
2.53.0

