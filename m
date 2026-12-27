Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360492;
	b=sZ45QtLh10WCzamxO5R/06mYjCcAptoZlH6cubx06xODG+poaEQ8S7DW3v78GEj46nwA
	 cFxQMb+lYXDejbzVe/d48PDINDlu3Yb1/ZViiPZOhrnFR3giqN8Pyn1a/jNtMCXRnnyZm
	 dwg+83qFxykISMV1jhc+88r7K7VNEgMUvMdk2jGGzO9PMybMWRA76b0epXa65dmxhDj2R
	 tVAhJHTHyrlPL/V2to7JqWFDHsMl3nWi7PuREy4LgmiFzByKCTGgm7WNQx3HWajLvTmAH
	 bDoj7zXhlwjM3jZYVoA1sxCCZlLpliMaRO7CnwD+HIXg/qKIgGzyFnwzCCUy2XPaa9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360492;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=43r1+JDxLqvvwQfYs1/Bfgj7fWxcqVv2ecA3ZOCzAR0=;
	b=Zs632f+lWllK16wxrNfizbe17zgpzeQ42rC2Qrvkfdl1YRxG6oLPMr3CmVCjUXp4IZ81
	 YCdfoT3MJVzU5enS9sBodHjHQhHl2L95hXfWIvoCu35nQqIOEVsYEX6H+/M8BLkDptg1s
	 RYrOfZwTQBx1YYcKcgcW+ev9lPT2F9TpXX8yLK8VGg+w2mZ2RDRQHtOhhhvbbbMUKMAfO
	 CCpbJ2hngujtpnW2elgj4AbgIC70lpWrqZ+8Efq3eKoQkSJGotbFEoj4MwUEDcX7V0Tgg
	 8E4rHFAVbG13BTlyUzbT32ileYMk3ZcCRmAWPCl1JGXTQPROvXTMyixm855+iNtAxeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=DUcpt+jJ;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=uaKS7VVa;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B32606A32A;
	Sun, 27 Dec 2026 08:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B32606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=DUcpt+jJ;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=uaKS7VVa
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798360481; bh=43r1+JDxLqvvwQfYs1/Bfgj
	7fWxcqVv2ecA3ZOCzAR0=; b=DUcpt+jJ8cgLwi7CJvEE+UIhGmP3YbpUndV+Po1MqMgQJMwxQ7
	55IB1C1px+XiMVvLltD3N+8Iedt8A3EI/TCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798360481; bh=43r1+JDxLqvvwQfYs1/Bfgj
	7fWxcqVv2ecA3ZOCzAR0=; b=uaKS7VVaXtcPwBMTRdr02g4/Whe+8uFldF5gTwDjiGVK/wPCdt
	tSd0jp2Bh/7S1yO8wZKRMSPjfvhyV2JIEKgUAlpNli6iLmZmpSqgz/ytHIItjl0yDIRTCL5rqx3
	BX5U3emczWP1HKljK5LdY3J7euQM842iLh3jeIQshPaIRiggnsqLpbRqgxuNUHn0/wD1okrUByq
	ebAo4EIzZyxPfIGIFlPJXu4GgIjQNSZm/DdfTC76gScsInrjEwFJ5yi9SJVkr8V8qo3gRlcBG/F
	ylF90GzZYAzOvp4GflbnYnAWpZmVryZ3AHgzX1HZkxSZi52UsEJpWkLY5gnJjIRrg2g==;
Message-Instance: m=1; h=sha256:1LLqaTN3TCxbj9lHAYwnq3YAXJcO+i7qgFZ4uJxb
	ka4=:W0cqDByJ7N5OdqTg0H0DyPyUzdR5Fx+qKvlnCs/AP/A=;
DKIM2-Signature: i=1; m=1; t=1798360481; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtl
	cm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PH5wb3N0
	bWFya2V0b3MvdXBzdHJlYW1pbmdAbGlzdHMuc3IuaHQ+,PGJhcm5hYmFzLmN6ZW1hbkBtYWlu
	bGluaW5nLm9yZz4=,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWFybS1t
	c21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PHBo
	b25lLWRldmVsQHZnZXIua2VybmVsLm9yZz4=; s=v2-ed25519-20261206:ed25519-sha256:
	WwSd0e6GtqJHGKfucqp0W9b/PyJ1jUvSSsyqEWV4zGXhrFSVlIDj68JEIDyJeMiHbI/GJbhj
	EE+CDGF0sCCPCw==|v2-mldsa44-20261206:mldsa44:tCNQF7kbQTOxc1Zv4jToTL1SjXEh
	SU+A41leP/hnWWw/mqjKe6Mj6ZsYHOsEBoN/KONgu09LgPinVdM/74Wl4eTYg/ZJOmlCICkT
	kA3H2OBfD87zKGuTAwQLHsMxzfKF4G8uUkUX6OCbn1q8bOc45y/EHWjphtlHVyyFC9qsxLuY
	PY3v3SVrTh71te0tVDRM2q2i4/ofPGEa+XSiGTnEqlSI7A7R7rcj67cpXkJAB4HkyWYykmcn
	NDZ9NvB3cp+fHZlIDM5NJiv+3BpUUVMsGn1cMxy56sdCDQpzDJrtn267JE9OGnBXV2xqgnw0
	BnnnsmwMZiUDjWtMmxbCvG6/tj6UMmM/y4qX2Fgh8SHfd87G9T6ORMB7LE7hLZJf8dC6U50A
	1zwrKzrIDYUDicRAQIZIRuNZ0mSRcR73i9c2pcttUUasQY81JxwQX1EmDDOuIG2M1aWFqaEp
	GT8p07ijeaqucxkkd9pB6lwIi5AnwxuCU/qpNs7nIsR0Ae1icICRVjrzqQbYeVnHuPc0r5M/
	ymMcqHxNb1hYwbQK/K6y4FTOYGt6xstrjWR3rdIS8RVK9F30IPLJv6y2G0Cw8fDe+n4zUaqg
	DzE8tAsjQAIp6j5RCpWXSRpTUHjQYQqUEaW8Taml8feNmG0VeVLy+KPZAzIcVVtlU/caUz2w
	ZEE5YfKYKTvRCraKv1iWIGqz/T87hXLNyPxBZ7LZXL9TAQYzNlW5oU9MSDHATLR4oq27Fzfk
	k+B+7lA5mnSim23BCKbKi67WY0QbItJj48x4Msk7gDI6CuV00kt4cTbfVVBf28kUYQUTox8u
	lvy2Q2TU3HtI3nrLKqigYo1vp0ScuVzQDGiwvLaz6RrTYbcLnZZBwsB7GWaBV7a+Nkh/iBnU
	dxQW/lHWyRd02qaTuvyUkOzg1pAj04m7wkGLcmsY0vEIKhzkUcDbM7rNOtzXt6LyQCPJ1PvC
	uynmdfgqIUIAKcfvJtMxw5FOzsQdILf5Eb8QHa7k21BypzrLq9EPBXHz7dW8R/EYlcKH5dqj
	vB9OXdwHz4oVN9hlulOVF1rbzpUszXOhocZwWUm0tYN9QnIGpaMIkF8ANkURivSUZ3I7kT3P
	fq7c+BN7bH0vI7+XOImkOaDP7kkg6C/6mh7sJN8S+94sLnDlT/2cjzC8aZ+hR3pMbvXxO+u7
	WD1+aN/cKNmfzHofD0XGT+Z85wn5iIZ60TKdEOmoKixKFkCQTS5V09y7LAUH4o3VS2R00AMV
	/TwdouexoM52LzJ3ACnUpyHIph4mfCc5waAZQ9+XwFSY+ab7a6dXF3Ejnzctv0M3FA0TSh6S
	+hukQH4KnGYPZSjGTIgtfDZj1cwtDdaYUkR3CHfcaH0+8s2PXkH3WyZGFyVh31OoLoydUvxE
	rIFx5NxwBrmz5xcfWbpYRRUgVL0mRZuY/m+ccIiMXHKxG1VcV8Km/r/oLSLscb7pMO/TNfRv
	KLz1TmnvO8X24QfC6kPPxnQfbigZjiPD8wHi9vsHkWm432uJUgMQmxCelZ/UYAc53NxPqziR
	acOdtMAJAduumlefrgE/bpYjPV4HmMz+bP0lJ8VSB1ni1l9bQ9oBFRlAUtginCpV8NZVGneu
	xFNu/hUmOqo+zpvA4TW9v+BFLu32mm7zrBqHiqwtUOEkTT+Vmu6yjOpgGdLq1r82M6V6/EvC
	XahOpI44FkbSKxlYr3ajOjNokLlSRZRDIE6sffHQrerDyc97MJDp3NTiRxo3ZKW/zW30tVa/
	MaxBoTqtmOSSnNDZsOFhngPekzeEQ8ug+ByvmdHJeJYnwvCt7LBeCnSH3UuCNOe4zIlHlJZ8
	NFKPvnfziHWFNTBOT6MPe42X9YTqHPTeGld1L2PDcsFmGPe7JbIcsWqhjnUu0EMd1GDhJJfR
	O7ZhKmOcKvhuKuLdvom+5llIRM5LDmNXcFgCrDTkWc7Jo/INIV4ZuGdsqLokDO/i7qMD77JG
	wnHPUtrXSbDOCICsG2T9mHWbzwCR/gmiXRnh+xmO0+AaUxTLOkqa/87iBfPzZ4Rwql0PxErf
	LEned21+IVk3O5XZy+ZLNZTiC1QVVqOgGvbGh1BEn6BKhIPsllue0vVev5+IHHyu4AQwvJ4v
	jH+H+WVzmEzRGqwB6YCqYte+4YwjATFlpuDMbGRL/SZLxjoLy0/EsmT3+DgDSR3HAg0oCwfP
	UlXRJambzA/+dQ71I6r6najOhN2IUIzai1ulZVi9npQtq0JwlVz2aXCnbI7X9047VHpdhqmk
	vgS30PgXRr3GL53oXxDN1VJEIWsA30lJe7kAgpN7Ghh0jInSC8NOBrsNuCezPpYMDp//bkSz
	nzwMb9E9EpBlBa2CTmUsLe8OQ5e3nh7HTik/s/i85ViUCnl8X6+cDWmQawnl5PCct0a42Cjo
	UR8N1vbCu8AA/NROOnHEESDMk1zHDu/PO/ZMg4P+qL4ST7jVDQlZ3H4HG60BPfY///m09Vcv
	kQ6ak6ST/wcu7I6JmjilFCXqYVXHCrQKobnyAs22KeaXcpaBGKsVvHMvnwrqfOF8UN01obRJ
	YJBfY8N1n2ubdypkJFkl+2UNJlQwdbozG065+MIv2Krvl+ct58nxfX3FC58mzfMvU27Oi0vs
	8Q3FcgzVpHEh27Y8dY2rdWJmPDfqo6eiCPieRZHOUM7ZPGODfkjwsIQeHqISMrKyoi+fx4Ok
	z/3x/bZnYezrdlmYrV7Wktlx8HzZusMbtbCB45pWFOjm/Q15kvyCLX0HpYqtT7Q6I29i96+I
	Mb7RwO+T4jb/0VhiMmcE0Dx5yiXVJBpCWDwcHXlYHvd2Y9O8HxJciMq8TrVAC+6osEkZGVsm
	moXKcFJ/MvbBM//gdxlAql0P0jj3wcjGmMPFezgMTVt9t7XYkOVC6p9EJ+QyDzBK/rss6P8Q
	sS4kGhj3DH6yJJZb3fJyqAJkSPduMoQ0dTmQszDmG4Tuwk1R5Oh0eruS6zdOoplvbv+B+HIZ
	A5SOO9yCV+GVGn/8hZu/0toBol9ZAk79wVuE/6USu0Fz1lOSflbB1bSeqWFRDjIcRF667g9/
	qYQIib02VG5lmO+hqUmTtDxQsqU3PB6y3bGIgy/thC7NUs9QU3svg23WuPc2V2cHGzRacXN5
	g4iSk5/R2+4DDSksLjE4PkxjaGlsc5KcvcPO+iIwSEpQXnBxcoeVwNXk6vX6BxQdNztNWFxg
	Y4+ZsL7h5fwAAAAAAAAAAAAAAA8jNEU=|v2-rsa-20261206:rsa-sha256:Uqwmlj3sdqnO
	P7r27FaD+7H1gvnd2en/osI1bqiYZtNLCo+geynh7az43RtvsWxlFJR8vtdaD46G6aZZ3p+X
	pd6rWKFz496hvyjVeJBz0+bFZ8zZaWspFcVbIY3IQz1zgBwVZBBUfFPniJRjeF+/XmeapodV
	UGLLyxR4W97qn2e0BvVmKcyd4zKXBPeFyi/KuQ5zxYhznXPCZhKuleLdIe4qM4LHfZbehU+p
	BimuCPM/DHg1LUJzNE8vNM8aO86ttPoUw7IUCgxF8GlLI2bxGhe5OIp1ctayGtG2VY2I/piJ
	E9GDTmGw3OxwKNamJSxjPb6Ht6VxY1xZEC8pqegbnA==;
From: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
Date: Sun, 27 Dec 2026 09:34:28 +0100
Subject: [PATCH 2/2] arm64: dts: qcom: sdm632: Add device tree for Xiaomi
 Redmi 7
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
Message-Id: <20261227-xiaomi-onclite-v1-2-be74722d614f@mainlining.org>
References: <20261227-xiaomi-onclite-v1-0-be74722d614f@mainlining.org>
In-Reply-To: <20261227-xiaomi-onclite-v1-0-be74722d614f@mainlining.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798360469; l=8536;
 i=barnabas.czeman@mainlining.org; s=20240730; h=from:subject:message-id;
 bh=W0cqDByJ7N5OdqTg0H0DyPyUzdR5Fx+qKvlnCs/AP/A=;
 b=vecWqKu0ep/DFfJP3cPdQYK6tEWwQGPlrtDzLKiyCts2axAbXcbYkyVQOcjo59MqydJsmJ3br
 RIsv61snCLmCIT23lLgfgNe5WJ3gATo1j61ogqT7y/0BeZrisGqFFex
X-Developer-Key: i=barnabas.czeman@mainlining.org; a=ed25519;
 pk=TWUSIGgwW/Sn4xnX25nw+lszj1AT/A3bzkahn7EhOFc=

Add devicetree for SDM632 based Xiaomi Redmi 7.

Signed-off-by: Barnabás Czémán <barnabas.czeman@mainlining.org>
---
 arch/arm64/boot/dts/qcom/Makefile                  |   1 +
 arch/arm64/boot/dts/qcom/sdm632-xiaomi-onclite.dts | 343 +++++++++++++++++++++
 2 files changed, 344 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..60bd3e7a9fe3 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -399,6 +399,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sdm630-sony-xperia-nile-pioneer.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm630-sony-xperia-nile-voyager.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm632-fairphone-fp3.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm632-motorola-ocean.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= sdm632-xiaomi-onclite.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm636-sony-xperia-ganges-mermaid.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm660-xiaomi-lavender.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm670-google-bonito-tianma.dtb
diff --git a/arch/arm64/boot/dts/qcom/sdm632-xiaomi-onclite.dts b/arch/arm64/boot/dts/qcom/sdm632-xiaomi-onclite.dts
new file mode 100644
index 000000000000..5e31abb47556
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sdm632-xiaomi-onclite.dts
@@ -0,0 +1,343 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2023, Barnabas Czeman
+ */
+/dts-v1/;
+
+#include <dt-bindings/arm/qcom,ids.h>
+#include <dt-bindings/leds/common.h>
+
+#include "sdm632.dtsi"
+#include "pm8953.dtsi"
+#include "pmi632.dtsi"
+
+/delete-node/ &cont_splash_mem;
+/delete-node/ &wcnss_fw_mem;
+/delete-node/ &adsp_fw_mem;
+/delete-node/ &qseecom_mem;
+
+/ {
+	model = "Xiaomi Redmi 7";
+	compatible = "xiaomi,onclite", "qcom,sdm632";
+	chassis-type = "handset";
+
+	qcom,msm-id = <QCOM_ID_SDM632 0>;
+	qcom,board-id = <QCOM_BOARD_ID_MTP 0>;
+
+	aliases {
+		mmc0 = &sdhc_1;
+		mmc1 = &sdhc_2;
+	};
+
+	chosen {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		framebuffer {
+			compatible = "simple-framebuffer";
+			memory-region = <&framebuffer_mem>;
+
+			width = <720>;
+			height = <1520>;
+			stride = <(720 * 3)>;
+			format = "r8g8b8";
+
+			power-domains = <&gcc MDSS_GDSC>;
+
+			clocks = <&gcc GCC_MDSS_AHB_CLK>,
+				 <&gcc GCC_MDSS_AXI_CLK>,
+				 <&gcc GCC_MDSS_VSYNC_CLK>,
+				 <&gcc GCC_MDSS_MDP_CLK>,
+				 <&gcc GCC_MDSS_BYTE0_CLK>,
+				 <&gcc GCC_MDSS_PCLK0_CLK>,
+				 <&gcc GCC_MDSS_ESC0_CLK>;
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		pinctrl-0 = <&gpio_key_default>;
+		pinctrl-names = "default";
+
+		key-volume-up {
+			label = "Volume Up";
+			gpios = <&tlmm 85 GPIO_ACTIVE_LOW>;
+			linux,code = <KEY_VOLUMEUP>;
+		};
+	};
+
+	reserved-memory {
+		qseecom_mem: qseecom@84a00000 {
+			reg = <0x0 0x84a00000 0x0 0x1900000>;
+			no-map;
+		};
+
+		adsp_fw_mem: adsp@8d600000 {
+			reg = <0x0 0x8d600000 0x0 0x1400000>;
+			no-map;
+		};
+
+		wcnss_fw_mem: wcnss@8ea00000 {
+			reg = <0x0 0x8ea00000 0x0 0x700000>;
+			no-map;
+		};
+
+		framebuffer_mem: framebuffer@90001000 {
+			reg = <0x0 0x90001000 0x0 (720 * 1520 * 3)>;
+			no-map;
+		};
+	};
+
+	vph_pwr: regulator-vph-pwr {
+		compatible = "regulator-fixed";
+		regulator-name = "vph_pwr";
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	__symbols__ {};
+};
+
+&hsusb_phy {
+	vdd-supply = <&pm8953_l3>;
+	vdda-pll-supply = <&pm8953_l7>;
+	vdda-phy-dpdm-supply = <&pm8953_l13>;
+
+	status = "okay";
+};
+
+&i2c_3 {
+	status = "okay";
+
+	touchscreen@14 {
+		compatible = "goodix,gt1158";
+		reg = <0x14>;
+
+		interrupt-parent = <&tlmm>;
+		interrupts = <65 IRQ_TYPE_EDGE_FALLING>;
+
+		pinctrl-0 = <&tsp_int_rst_default>;
+		pinctrl-names = "default";
+
+		reset-gpios = <&tlmm 64 GPIO_ACTIVE_HIGH>;
+		irq-gpios = <&tlmm 65 GPIO_ACTIVE_HIGH>;
+
+		VDDIO-supply = <&pm8953_l6>;
+		AVDD28-supply = <&pm8953_l10>;
+
+		touchscreen-size-x = <720>;
+		touchscreen-size-y = <1520>;
+
+		status = "disabled";
+	};
+
+	touchscreen@38 {
+		compatible = "edt,edt-ft5406";
+		reg = <0x38>;
+
+		interrupt-parent = <&tlmm>;
+		interrupts = <65 IRQ_TYPE_EDGE_FALLING>;
+
+		pinctrl-0 = <&tsp_int_rst_default>;
+		pinctrl-names = "default";
+
+		reset-gpios = <&tlmm 64 GPIO_ACTIVE_LOW>;
+
+		iovcc-supply = <&pm8953_l6>;
+		vcc-supply = <&pm8953_l10>;
+
+		touchscreen-size-x = <720>;
+		touchscreen-size-y = <1520>;
+
+		status = "disabled";
+	};
+};
+
+&pm8953_resin {
+	linux,code = <KEY_VOLUMEDOWN>;
+
+	status = "okay";
+};
+
+&pmi632_lpg {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	led@1 {
+		reg = <1>;
+		color = <LED_COLOR_ID_WHITE>;
+		function = LED_FUNCTION_STATUS;
+	};
+};
+
+&pmi632_vib {
+	status = "okay";
+};
+
+&rpm_requests {
+	regulators {
+		compatible = "qcom,rpm-pm8953-regulators";
+
+		vdd_l1-supply = <&pm8953_s3>;
+		vdd_l2_l3-supply = <&pm8953_s3>;
+		vdd_l4_l5_l6_l7_l16_l19-supply = <&pm8953_s4>;
+		vdd_l8_l11_l12_l13_l14_l15-supply = <&vph_pwr>;
+		vdd_l9_l10_l17_l18_l22-supply = <&vph_pwr>;
+		vdd_l23-supply = <&pm8953_s3>;
+
+		pm8953_s3: s3 {
+			regulator-min-microvolt = <984000>;
+			regulator-max-microvolt = <1240000>;
+		};
+
+		pm8953_s4: s4 {
+			regulator-min-microvolt = <1036000>;
+			regulator-max-microvolt = <2040000>;
+		};
+
+		pm8953_l1: l1 {
+			regulator-min-microvolt = <975000>;
+			regulator-max-microvolt = <1050000>;
+		};
+
+		pm8953_l2: l2 {
+			regulator-min-microvolt = <975000>;
+			regulator-max-microvolt = <1175000>;
+		};
+
+		pm8953_l3: l3 {
+			regulator-min-microvolt = <925000>;
+			regulator-max-microvolt = <925000>;
+		};
+
+		pm8953_l5: l5 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+		};
+
+		pm8953_l6: l6 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+		};
+
+		pm8953_l7: l7 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1900000>;
+		};
+
+		pm8953_l8: l8 {
+			regulator-min-microvolt = <2900000>;
+			regulator-max-microvolt = <2900000>;
+		};
+
+		pm8953_l9: l9 {
+			regulator-min-microvolt = <3000000>;
+			regulator-max-microvolt = <3300000>;
+		};
+
+		pm8953_l10: l10 {
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <3000000>;
+		};
+
+		pm8953_l11: l11 {
+			regulator-min-microvolt = <2950000>;
+			regulator-max-microvolt = <2950000>;
+			regulator-allow-set-load;
+			regulator-system-load = <200000>;
+		};
+
+		pm8953_l12: l12 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <2950000>;
+		};
+
+		pm8953_l13: l13 {
+			regulator-min-microvolt = <3125000>;
+			regulator-max-microvolt = <3125000>;
+		};
+
+		pm8953_l16: l16 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+		};
+
+		pm8953_l17: l17 {
+			regulator-min-microvolt = <2850000>;
+			regulator-max-microvolt = <2850000>;
+		};
+
+		pm8953_l19: l19 {
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1350000>;
+		};
+
+		pm8953_l22: l22 {
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2800000>;
+		};
+
+		pm8953_l23: l23 {
+			regulator-min-microvolt = <975000>;
+			regulator-max-microvolt = <1225000>;
+		};
+	};
+};
+
+&sdhc_1 {
+	vmmc-supply = <&pm8953_l8>;
+	vqmmc-supply = <&pm8953_l5>;
+
+	status = "okay";
+};
+
+&sdhc_2 {
+	vmmc-supply = <&pm8953_l11>;
+	vqmmc-supply = <&pm8953_l12>;
+
+	cd-gpios = <&tlmm 133 GPIO_ACTIVE_HIGH>;
+
+	pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on &sdc2_cd_on>;
+	pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off &sdc2_cd_on>;
+	pinctrl-names = "default", "sleep";
+
+	status = "okay";
+};
+
+&usb3 {
+	status = "okay";
+};
+
+&usb3_dwc3 {
+	/delete-property/ usb-role-switch;
+	dr_mode = "peripheral";
+};
+
+&wcnss {
+	vddpx-supply = <&pm8953_l5>;
+	firmware-name = "qcom/msm8953/xiaomi/onclite/wcnss.mbn";
+
+	status = "okay";
+};
+
+&wcnss_iris {
+	compatible = "qcom,wcn3620";
+
+	vddxo-supply = <&pm8953_l7>;
+	vddrfa-supply = <&pm8953_l19>;
+	vddpa-supply = <&pm8953_l9>;
+	vdddig-supply = <&pm8953_l5>;
+};
+
+&tlmm {
+	tsp_int_rst_default: tsp-int-rst-default-state {
+		pins = "gpio64", "gpio65";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-pull-up;
+	};
+};

-- 
2.98.0

