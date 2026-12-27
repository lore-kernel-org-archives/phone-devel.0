Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360492;
	b=olI8sE+HoVbQGuaDrC/eW+6BmkfOfgDLnxXiUcrhZ1qu0FayZg97Q/x2o0rA5zwSu+0Q
	 /O0UGTe1ijYAc4FX8SNy+gyZM0nm3lmOCXC0y4+24PZaHHHKOiJ8GM6L2H6ABU0wVgXUM
	 urIBVpgmIrWoKH8Z9aVX5T7W3yZ3AzW33BxwiwpUlyRFLGPmWFqy4980ewqOZ0oYTQx76
	 AM6EYHJoQ3rcDfg4XVtXYole80XyPKwhbtesFhtSe+NGjdizsr8XlLsFB2V1nE78MMkm+
	 oIk+q7XtQssE771scACeKmiUmcEkZGSyhWgh8tsz86SGid4u7jOXSoGSb87MXRSjkuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360492;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WpeKAJeqI+YzAQHTAs67Mu48H6pwdKoHGR+J7x91EHw=;
	b=G47f7mPXZ6RJUmEhfPIc4TIJVNKFrcDtWKp2hLB3F7BpENG1nlMm871wXsa9oCLPTY10
	 SOVWzR7NdlokoNaflmorc2+VMJXNnH5IoUnRjJI83+NdA9wER0jd9uINXANKYWVX2gEMR
	 dIy1sHuEzVKavEBw4nVWUy/9naxO61w3aK0z4QCvpi/g34DVQx0ElDIGV4vT8sCcf284o
	 3V422MP4avG3nURPSoAzQchvd4Q9LPSIeAQKtepXCeKI4lwojZ3kW84zQx8tA5p4T2SBi
	 S8G2Sdi7mT8bOK7IO828xq5dU97cjnlnPIR0iT/XRbX5Mdg6TrvWo/C2hSSO+wX6YAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=RFk687MK;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=RpBxmRTD;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA64606A329;
	Sun, 27 Dec 2026 08:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA64606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=RFk687MK;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=RpBxmRTD
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1798360472; bh=WpeKAJeqI+YzAQHTAs67Mu4
	8H6pwdKoHGR+J7x91EHw=; b=RFk687MKBzx+kOF/8LAp/rMBC2vpJbpGV+YeCat+M8v+VaaF4m
	lTWUx6ggMi/mzToAU/sGpIoMFtwXG4No25Dg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1798360472; bh=WpeKAJeqI+YzAQHTAs67Mu4
	8H6pwdKoHGR+J7x91EHw=; b=RpBxmRTD+eBHEz9g3ghzwvHbXO9hMKgQLf7W5FMPUY2MSRv8+F
	y31d6jirCA6YCTKyONv2vcYacGEDbOA6kvye3Xu8yQqjDwViusWtibp3qNqHuSW+CZOo7xxd54K
	SuT9SrxHvhXdjmZnPJiTOX5AM6uKYEl1qD5jysga/lY7+MwekI80KLMhwnskej3PuZz3QklgChj
	sWp+LpbW58azg3GUMzfV5Hg4TDfd1kY8hhsh7vvvPUAvRNZbu3lIJJmeB3RnuC9AsDpksVzNcLT
	pWw/7HK5Ja8TXvSmJVXHGiq3tjJdWc8LjM6IcF2RaD9Gsv1sPxzLqpOOxdMcMHt+yow==;
Message-Instance: m=1; h=sha256:bc23wgFnXOcksMsroM1LIV//pf86o+EyURkXCcz9
	bI8=:dRJ3Uf1ujpNc0t3n6X6brZrPZcZ9xnNsoyXVnUwhgzk=;
DKIM2-Signature: i=1; m=1; t=1798360472; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtl
	cm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PH5wb3N0
	bWFya2V0b3MvdXBzdHJlYW1pbmdAbGlzdHMuc3IuaHQ+,PGJhcm5hYmFzLmN6ZW1hbkBtYWlu
	bGluaW5nLm9yZz4=,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWFybS1t
	c21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PHBo
	b25lLWRldmVsQHZnZXIua2VybmVsLm9yZz4=; s=v2-ed25519-20261206:ed25519-sha256:
	Kf6U92cNQs9e2lnKe3Mr9fTzRY49C+xSy/cOtJeGWU0mB0kl3m5p+XFeDUnVdNIK7hutkLJu
	q5UPOYLPRPCYDg==|v2-mldsa44-20261206:mldsa44:JE4o4n5E903k4JkY41m91jBcq6Fw
	MFtSp9ZrYgPKxW5kDSQyI9JN6i3KDYRiv1Ym1U1mMJaqSqMIaktoxw+fTLxeLGZoEqEob3fu
	1147CffS6WXB7hauyyMpnQX9cjrZU1BCuyH8LJ7+aLJKvk8pkoExI30wKOgDk74bgXovIDd3
	FmyQolVIvBZoixd3cm+Txr+zlY2oVSOrTQ1DFza6hR4zI5KkU7OaJRYImzjHTe1gbkfCDe2N
	u7Uxx/0lXwYL6t1jeFZSoNpZdzWJO1xxMzcAJxNguU2Wo+QWr7+GTkbQMg/5v8/SwAS3gNSW
	i8e2j39S7F6cuDFuSy+PRng0uU8bf4c8T6SMwaB/mMgFUTduB0cZIsYOgIJxiIdmNIZ9pJPn
	4Dv7RkNWolavPlvQg7vr2SEEJkmv9YVdXU1dyjatCTMPEFJfSM/ndLjjczHRZsSVvszuX9m6
	wn6V/VR8ZkOGfxQkbfOvqikJYyQZILmmXvwzYitVvcVMOO90G3dosg64gA1X/2ciEUjh+dNw
	GthEul/gUPfroFNlTeTJUsn6Xis46NZQgbOgCl7GUrIeSWWnO1L5KgVMQTsqAohAKQ2gfq9L
	EAlkd2ed3DusbL+v22F7bFD6lgMxYOtmgDjsPpbZ12mp1I6bDP3d6A47BUOJ4NyXmd2e123P
	HHyWuq7Vjz8YCziysgnM8OOZZFkrofM/rPVk6n8gLpu37vBKttzGM0OAzddIuew6goAJB9T6
	w5lzVnltbmmGC1gEoQM9efEueqlsmVEcPqvxeOoRrSxkUDmDIhlbfEn2j+gSqhSZuRUPyiN3
	2pCVxXMa0V3mjjsk0MlDittSK3ThqpzRIqeDkCJwMI2BcxVpSdaPGGGDQD56ZkkFFTDk6C56
	W/zPJ1McmfDYxjL+svNXDbAMPsvekeCTyNH4Kq2fT7ya0Ku3nnvZ/KQot6J/Vz85t6iS1Fdp
	EIs0YPWONuEJtbTC+uL9uqEMYpEcRTL/B/Nl72h2Kem0ShuIeiM1cQKRK6TxaiEYQ8UtDDjJ
	lYkG1BUsTZFgt/WpvG0w/LYD+EMCAcekhhK0SL96Cr6sxncP3Z2KdMTY2UbiQWm7rfPXk0wG
	pwgnsIKhCcN8+gxbGV/vsIzAgNqjAFC/go008EWKIlbhqEbltcsxFURSf/46P9zHwZFJC87u
	gEhqS70GeuJ231xjV604puWhAJqQQuCtUNjCtMEsJUM4DETjmFN+JC1usXYb1OyObZiakRBn
	pRqBoMEEPzZiRGiMokjdt1hfI0p287i7ZSs04fSx4ZDZZP6HexsmWPwpldhwSfIeLQIbkKxh
	V0NMzpDFRErjYHTjeq6Ix+K3/ZHElRfLAoaG4uvnIcZeQzjquNg4+MvihaOHOLLXntNgr7Cy
	tlPTlkNuDrNp8R7oi90gDudtPSBRTLVINuHzXveSl3U7TAt/81m7+kfcicK1obcI7U9zmQrQ
	MbTahhUCQYfQouA7wwUBzmq059VID6O29dXqC5Eq+FQujszQKMBxBMSP2gVogZ7y55n74oVN
	Rx0O7VO+tvGTk2dPOEXvQKxlYLegNDU9BiSaoaaGrOdOQffk9Vvs18sWouIf7/rQBkHPObn2
	syCD2HVZmlxO6pNSJzCxg0xli9JFVcK9F6G67bbsxIz0dcVWVSjvYjxDCOtc3lQdMTgKBHNS
	1D+MzPg/vNiI+0We5Yrmsgn1SPYjLdh2JlCT35PwiuCH29bT+DGtxzUxENBoJcXdiCRjRqUv
	YVnhAHesZ44dcBw8tDxxiyaA8G1/ntNgpXgWHO1IY2OwjI3KD3K8OFWnvWJr30IgReafv8by
	S3GZqP6YVs0v48ptFuNI7A9f4IPi8GpHOZmwymJPcpg+cdFeL2bW80LQlbCoqt5WuRlgquFr
	ii59rFxJULSAEJmp8yr9shZgs+kvin8XKn2O+1+TTrDcDdyugwNEE+KQBht7EthAJ5q69x7j
	SXd0AQP9HDcgCTnfbEHoJ50Og+uZ9ShEfh6KsfCJAbtDsCUta2IpGpymC2j8qi7HYpH/SeIM
	gAJ/ec3J6OY814TDn+1J6qYW4N/z3hh/wN6Oi3fDVSk9x5RfRkkW6aH9MSaTQSmu0uLxZ4XI
	21/M7yDNikU9T5rtq7Yan4HdvHaRwyZi3mTP4lZiqX1w6tAyXMdTf2S6vpahHMTv5yXYgymx
	d0aHzJX19/awh29ZH9QZccRMaTlF9rg7jPhTKRGammNNGf5EpbAg7ca7E4ZGpYuy9gEAHoPU
	YX4X8vMPHMKQ7H7nwF0utpl/oQG0jWRwwPIW+xYGsU7PhRNrxgvAVnjQuggcE1Dyo5ojy9wH
	pg9CjXYyBw9EsAYULoFGACmtcKVOTN7ZnjwB/jb/l4uZIfvWp3qKgJRRp4T6+qCcShzzQ/kf
	Ro1DP/asLxz3esQC1ha5lomzATz7NmXWAX1NRyMTI0te6MoLEtSErwz1+ubG/kzM2WhZr02G
	I2mMCLcCNMbFkRImOXx9sn58+E1ArlM0K49F/5UTqpk5HxiGmAtFZi5ecglwZyYjP04yvk4g
	s9un0RV214jASiaegjoXUJUb9RpJuS9lJliOMRE2qzZvwcYE82wJXNJtFkOWqQkifU51SCYT
	YBlz+GzjnfZoeUvAM0kzWmPJ+lg6vZMab/QsJ7gSQFptZQOTmAtE7Hkop4hrLqeNJUha2lyE
	XuvuMlTOUo9ywXNHasB5u2TXM73f0H7VA2jUA6ORHzpF0g+NfI0JsKf8VsJ75FdzYPI40oP1
	lWZbTAJZ9QOQRNKzEcbx4OQ8snFLHmA7Mjcnq5gQKxeazQa7v51HQgfm9Tjq7SGS6Kqm8if+
	GjKLnhw/olDy4fzBQJnXRX45dL37BdYl+kUa2L+2KtmSX3eJbpCMQRWXY9b2wGfEaoCri0jL
	TS7JL4IbphcsrMgJNyXZ9aIKlwPt/i+PItdDwKCpAd2ksVohc0qVV1VUbGA0OAZds7a8LURQ
	Khd7jDLoezUoFa3hVh1TLbmENpwN17wiecJQWVE/K47pdk4fYKbKcUejzW9rtdzaCtULrKO2
	UnqkjcvWDCgk8bAOqe1RlcB8Xy9Fbtuk5uuhjt2IRLsYXA+BnfeeYQcD+2QR+fgSGBklKzRH
	eHmLnae2utPf4+vxAxkiJy1YboGCiZiotcDL1vLzCA8hSElLT1NWiZS1wMXP2ePk7/D9/gIm
	MDVRbnl+jpS+9gAAAAAAAAAAABMlO0c=|v2-rsa-20261206:rsa-sha256:UVlr1WyRYSTC
	ruK9iODlBt8FfMAu9+ERVAcWyFGFRxqvm5fn7GWGTa7cf/uK0jec68zlB74WPb31zxfxc2+R
	mO5qjvtIyDrDRrblfFyXKIkvvqwFkMYmWFqKQlDWRxSuUJ/lEI7k95bQh+M6qX/W/rcUWU7/
	8Y4KjrsQqafpvSV45470WhnHai6elrRGrKgVOY2KQ29KH2KsyThUlNxBJ5fiKsLA46EnfKbe
	g4osfa3FkgjQj/8sn3jFjfk/2qz7pca1mKV0h12+uKWmcMYXgnC3Z9or2fO2kxoaPNulrR8g
	/e+qFkDun/Dyj8eZj7HuEGufNcJzE0Z+1a8muc/hyQ==;
From: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
Subject: [PATCH 0/2] Add initial support for Redmi Note 7
Date: Sun, 27 Dec 2026 09:34:26 +0100
Message-Id: <20261227-xiaomi-onclite-v1-0-be74722d614f@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ4CIQxA0auQriWBRlh4FeOiQmesUTAwY0gId
 xd1+Rb/d6hchCucVIfCb6mS04Q9KAg3SitridOABr1FdLoJ5afonMJDNtaWnA8Gj5HIwYxehRd
 pv+H58nfdr3cO2/cCY3wAUmSwhXIAAAA=
X-Change-ID: 20261225-xiaomi-onclite-1a56c024daa5
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798360469; l=697;
 i=barnabas.czeman@mainlining.org; s=20240730; h=from:subject:message-id;
 bh=dRJ3Uf1ujpNc0t3n6X6brZrPZcZ9xnNsoyXVnUwhgzk=;
 b=USjvthslEYgQ7rwWj3nwee7CxOrDqWkqEWVwxn6Tm/cZS6TNEKZ2QlmetpvBhnVFCReVfrPqx
 4jpDiN8F9/aBcY7eoQnTpGPm/w0XBYF9JTiwJFUBbFaK0jS2hj0mAmP
X-Developer-Key: i=barnabas.czeman@mainlining.org; a=ed25519;
 pk=TWUSIGgwW/Sn4xnX25nw+lszj1AT/A3bzkahn7EhOFc=

Add initial support for SDM632 based Redmi Note 7.

Signed-off-by: Barnabás Czémán <barnabas.czeman@mainlining.org>
---
Barnabás Czémán (2):
      dt-bindings: arm: qcom: Add Xiaomi Redmi 7
      arm64: dts: qcom: sdm632: Add device tree for Xiaomi Redmi 7

 Documentation/devicetree/bindings/arm/qcom.yaml    |   1 +
 arch/arm64/boot/dts/qcom/Makefile                  |   1 +
 arch/arm64/boot/dts/qcom/sdm632-xiaomi-onclite.dts | 343 +++++++++++++++++++++
 3 files changed, 345 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261225-xiaomi-onclite-1a56c024daa5

Best regards,
--  
Barnabás Czémán <barnabas.czeman@mainlining.org>

