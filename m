Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198063;
	b=A1dYxL5RlcsUeN96XkgoGhVgie31pSsnO2QaIhBmRI5qmtmndYq2aafX8HMEVIjEyiIt
	 bjXCUwQjgiFc1fQHteZF8CvHP/SxnVdAGWiOalnwOGjhFC09SR+Ckd3pF1npwuSiHfBME
	 0X9m0XrvZ3LqWa9jeXnPLKJEGJvHbPCgqI+8FjSPOYsas1Ph/NeT/a/YmC0twl2sh0ZFu
	 hn5QrG7km3ZbvtAEvqe086wwzc89FOvoSwDAOIEJtl3Qqf0fNVR4LH7VV7R887z1K9Li5
	 WOT25BZbZW2NW/+0hxHg5NhdgX8W3sZGtY3OQrXEmCT0q5axFR3YQRKlAmlJz7iZTRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
	b=z7tykLT4HUI+2hhI7zFw9y4xgoqXu3tJUfK+y2g+ech6TCm1E22XtNmK52KMuACSpF+9
	 x/g36U9/Vx5F7I3ThsqmFF095UbResC/Q86iQ5xNEnjosInVlj8Lp82hed1TgePxIa7jK
	 MU+23r552qqCo8DEbv+rZqamUhJRWe26Q78yHU9y4zPAA4J/86CEG3mpObRq0HHrbqcVu
	 neB0kM8y8I2U2TDwyoMJ3m5fXDyGnimRn+inGUsFoqvW2N8AL/SVrYF1WY7PQF627iuoa
	 Z8gvQ0SpYI51nZ4Qy/9qZTZOGvgkX0nczhzTk3lorsbwoJC6oncXSht9WWz+hnJ38Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B0Jk9tG/";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC070606A33B
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 21:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC070606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0Jk9tG/
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55d67e5a29so385514866b.3
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 13:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198061; x=1797802861; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=B0Jk9tG/+1ln8VGyS8UPgWGLYQekqZ3/cHDg/XRrzWb1dX9DE7ezwYC+zp1b6TVEiV
         uLhUZRd7KlCyXHkTozovJiWMdMrLXhKq+LeAGAnEhS+886OKUKSbPh0ppcZkG2pArarM
         XkKHsEdMK3DqZ+kgUKFt9KuYe66aBiGgdbLajAKsFWYSFTswHz4ZZjHml7tMj1xrJBE/
         UjQD1O5ytJtqsv2iVszaRdlDPW+7PhGKKj6dsDYU7Wgn4E8m/na5ZaDJGMf7u++9w3fC
         OazyegjVBI+Za+ClsJWfqu2t7gt+ZvU51TxG5tjlUGb/KdpKjZCAv9mnYfWdM5o+fdWd
         r39g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198061; x=1797802861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=RWZ/n6WfQRpXZP/gJwbdzlm7JduvLlo1BuT9mJRi9rNRkvnLVg+dnY4qM0MSf92uW1
         juc/SdIgzJ48HQZ5utLnHKJ+18UbIs54putzAFABpAc8YCOZYN/jOT/wZHfSaOU2Whp4
         oD3XwsiPkCo9ocYdRa5Yq6m3vHJEq6Lx0+9gqDO0kjV2zC6DsdqsQDpXaONFMuVIVExI
         7DAwpQH2DrszMGVDTY16kpvWnirlSk03gwgYNYXFkKH5R8Zucnun86AddkIeWHQVHN4L
         kSExFaOJ1yrC43c5BBWZsTn4qtDH90UxOxxrUUIJIAS8LJx87ixw80IJ4BDR34T0RDtu
         Ce9g==
X-Forwarded-Encrypted: i=1; AL+hErHGcD/ElQzn3ehl25KDUYrHTwXyZK5FvjHDWFpFFFRJwcVl7/RIBbGEXkX//0GgiBF8VTmN+ToNHKLJDQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/G/fnAQ+ypp9+l4Ix4vMGg1AUtGj4P7EWI6pOVB3x4r5FEpkNt
	R3Gu9PorpXzDhTXeVoSwWKoNqiDH1W0CxLmH3UC10eYEjJSTCoNhq0Cf
X-Gm-Gg: AZFdTZdyb6p+TEPa9dI5D8w6b9Zg1FgY0JyUH7YjeuYcItT5cv/2WapMcrhYa1xQBKY
	fnvgIzJ+rFQSJhpPVwVQMUUd6qk4LxppRdUOJk8eqz0IXZVgAyPKpKsjauegB6f8V3vbgOzLQRu
	uzuq9nq0aeS4KnF6htorHu3pDlerzaAIrbJhRhIc97BJbuFp6/Yq/iMSXrVPy9uooehmO6qNbFX
	SWmp/53JLqdP2TBIBHf/+55n8BY04qrRSd3738BKsm6XG3VH5lJo7KH01CTJ0TKy4+SyK62Osfa
	DQ969zcrTN4Nj0W/yl8E4QrLUZIf+sW0Gi/kCyZ404FaGBJhLt7s9BHdkchpN6Ywh9ZsVxHxvEs
	qw3bHW4buA1dirDHpZBgWamU8k8L/LDtdo8gnZ07q/CersEzouZXKxoxTNmguj5DChujt8OKazH
	rS1bjWdvGUqfJ0SET+ZZFUt2CvItjtrtoWtr4oKbnhGyryQgzVzFGixYg1023iCKOG+LqRHF6cv
	SCjbjkb7UGR5uQrEKNUlb/YUJg2Eyhkta8EO53c/+Of3dI9EFuVd3voKM/mLSM+Z0DhUmINsm31
	U9TFjOY+D9PqPZBQSZZJNmEAlo7+scKVJA==
X-Received: by 2002:a17:906:794c:b0:c52:490d:70e0 with SMTP id a640c23a62f3a-c55edd6a9damr279409766b.37.1797198061117;
        Sun, 13 Dec 2026 13:41:01 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b794sm1386445a12.8.2026.12.13.13.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:40:59 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Mon, 14 Dec 2026 00:40:50 +0300
Subject: [PATCH v5 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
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
Message-Id: <20261214-isg5320a-v5-1-de5c0b012d65@gmail.com>
References: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
In-Reply-To: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

Add a binding for the Imagis ISG5320A capacitive SAR/grip proximity
sensor (I2C), as fitted on the Samsung Galaxy XCover5.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

