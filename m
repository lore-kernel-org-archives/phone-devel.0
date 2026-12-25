Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225331;
	b=zD/GZOc7KMMtI5sravpyZAniyQn4GoNwfgfvyom1HrEZggSeOu2W6+xsEuegqaYGpTDo
	 iNW/VcFLySoTE4+qAA9qStLFNTtf7CmQX6YXL6fwfA9VkDMkbAAJs1O/Kmx24sCo0rqTv
	 0O1aLaec46ZI7r4DCxHAXPkOcHI5mm4J2654lQHV9yMnpOrLQftZAZI9XC0AXgZB9ljzp
	 qVkzsNgSLj2O+bKwIbDN952XrJ/0ihyZk58NSqXu1+41rDFfeZbQQcieCxQ7kyg1J9CFu
	 VrZNajAGZnJbhkJcy9SfcpkMs9baLJXkvYHHDyPZGlBOokeOYdCbRzU5F4Qzb8j2m3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225331;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IoPIBlMM7p8x3DNUbZxCIRXiZCWbBobQ8OOa/X0YV1g=;
	b=HV0ARB3F/HP1CKYhvKDDcdzP1FWJBEOsMfkpr4N+03L58W1NwMfSVJYFefdH+a0NqDjQ
	 zdDxOPywrT9SMybKkXJBM0Yf7etH+PgNX/+HNn2iuQ2nvh9ML8h+LGXowrgKMp1+RyXH9
	 wd9MO2Ira81qKDu2UpV6iagj0B7yLGt2IORyklKB6OD1OuNR9rN/51FftzXYqrzNceUd9
	 DMOmiz5SwRSEFiHOulF6VwY3/xJMxqU0O2TfwmeEIa54dzuXPqfKBbRFOZLnnpwa+X7+4
	 91Gao6YhU1m8Vr4aQjgXeHvdbgWZ6oA9s5olupvcKnISBc0W+kFznUNnglSLq05VdxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=lRHEUdL8;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b="DkMC5UU/";
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8E7606A334;
	Fri, 25 Dec 2026 19:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8E7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=lRHEUdL8;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=DkMC5UU/
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1798225317; bh=IoPIBlMM7p8x3DNUbZxCIRX
	iZCWbBobQ8OOa/X0YV1g=; b=lRHEUdL8Ekx4Cc6UxD7+kFKtQoLeFXrGOqtukyJjBcO5aPgnRO
	KU+XuII9lUJLifOwPEJpepvGXmIAjWe9EkAA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1798225317; bh=IoPIBlMM7p8x3DNUbZxCIRX
	iZCWbBobQ8OOa/X0YV1g=; b=DkMC5UU/xurUEbGFOXij7ShW0EEy0hEu/XOtYrNv64ZFpl5Lcc
	R7wAYKrw2T3t2HQOvp/XIWTUKwB1McuPYcvJVkATSfzUAk6rFJWz5KSxtWPeqWAfECdyAlmPA6x
	KPz2DdBsJSsOwNZSNtBRGCmts0dREG3BS7zUZLhYhsderldMgkIXiipu1x/2CrHklfYtDI/HmDV
	2OV+A5x4DWrPRDdR4HTNdjCDBvclfOWBBdu7imDG18CyzxgaA30CoL62rH1lfD6KXhIcct7kgSS
	n4kpSdnPs3gcqUwewvzqM1UAHDkmjHK+LLexTgrqwXX3wD1bSX+OsqhRxIKRiKibBkA==;
Message-Instance: m=1; h=sha256:0oJ++ZewNy1B+s2M57n1e1gkBAq0HcYjJP3n19xB
	EOw=:ejvKq0XNFWK7o21UG6cYb1lJpGhjic6Plfu/uIuu+rc=;
DKIM2-Signature: i=1; m=1; t=1798225317; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtl
	cm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PH5wb3N0
	bWFya2V0b3MvdXBzdHJlYW1pbmdAbGlzdHMuc3IuaHQ+,PGJhcm5hYmFzLmN6ZW1hbkBtYWlu
	bGluaW5nLm9yZz4=,PGtyenlzenRvZi5rb3psb3dza2lAb3NzLnF1YWxjb21tLmNvbT4=,PGRl
	dmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwu
	b3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PHBob25lLWRldmVsQHZnZXIu
	a2VybmVsLm9yZz4=; s=v2-ed25519-20261206:ed25519-sha256:jFulg4Hq/bXlcDKptssp
	fUIi0rf2jy43MRLiGDw5HYZHqSl64U7WRYZptv306nIiipjRW70CCW/T26d30j/hBQ==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAA4cLjw=|v2-rsa-20261206:rsa-sha256:URfOoY5y0w5l5tiTRPUiQlUTe+v7
	6I2QVCZGW77dpNJKK2vTo8bezHa5hlas001ziHsY6mRsEe5OfMceMj1rmOFCQ1swhQrcgdEA
	ESMJ3yPBxvPCJZlSRjeofKIkV2VE3zniXcyHOng2bnGS+P8cNvXxHRFhu9YQVYrtoq1wv7CM
	ago0bWtexhMgat6gs7XtuFKzRQ9obWd+79gkzb2f9u14+KKVrh5P+imB7qdehCQbikyJJduS
	DxvguSfqr2l8FeLP5YMXVc3hzA8sdSmwG6IvpiAwzrfygxr02raWhx1viMwcvtvk2SkZWl1j
	Hog/fyjaD9c2F8YLqcV5tHnp7g==;
From: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
Subject: [PATCH v2 0/2] Add support for Samsung Galaxy A20s
Date: Fri, 25 Dec 2026 20:01:54 +0100
Message-Id: <20261225-a20s-v2-0-bb6af1d21315@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWNyw6CMBBFf4XM2pp2GgRc+R+GRSkDjNGWtEg0p
 P8uj7g8ybnnLhApMEW4ZgsEmjmydyvgKQM7GNeT4HZlQIkXhYjCoIxCFUVpdWOVxhxWdQzU8Wf
 P3OuD47t5kJ227WYMHCcfvvvPrDbvn9RHclZCiio3ZVdi1Uprbi/D7smOXX/2oYc6pfQDDkZG8
 a8AAAA=
X-Change-ID: 20261222-a20s-1778c3bc1325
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798225317; l=1342;
 i=barnabas.czeman@mainlining.org; s=20240730; h=from:subject:message-id;
 bh=ejvKq0XNFWK7o21UG6cYb1lJpGhjic6Plfu/uIuu+rc=;
 b=HSXOlmue7XsVRxYKA5hqw5c1j0c4i7DeWFvCr5BT5UUO0hRbQNg19xPC3NC8jOUSwn1X+l6fz
 8FsdRzqphBzC6b9DhbTejBA+P5p7gpMMz+Pzk7BoZ6vqHLAI9uCJb8t
X-Developer-Key: i=barnabas.czeman@mainlining.org; a=ed25519;
 pk=TWUSIGgwW/Sn4xnX25nw+lszj1AT/A3bzkahn7EhOFc=

Add initial support for SDM450 based Samsung Galaxy A20s.

---
Changes in v2:
- Define pinctrls for sdhci_2
- Add __symbols__ node to make it able boot with vendor bootloader.
- Use gpio_key_default pinctrl for gpio-keys defined in msm8953.dtsi.
- Link to v1: https://patch.msgid.link/20261223-a20s-v1-0-95a8f829d0ca@mainlining.org

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: phone-devel@vger.kernel.org
Cc: ~postmarketos/upstreaming@lists.sr.ht

---
Barnabás Czémán (2):
      dt-bindings: arm: qcom: Add Samsung Galaxy A20s
      arm64: dts: qcom: sdm450: Add initial support for Samsung Galaxy A20s

 Documentation/devicetree/bindings/arm/qcom.yaml  |   1 +
 arch/arm64/boot/dts/qcom/Makefile                |   1 +
 arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts | 292 +++++++++++++++++++++++
 3 files changed, 294 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-a20s-1778c3bc1325

Best regards,
--  
Barnabás Czémán <barnabas.czeman@mainlining.org>

