Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587488;
	b=vB2hnNmyAAjrWpPWkEEAWbyzjdrcucTqktCLCeLviJ9gDLdXrNqgADlVTvf3LogHtgwL
	 XnTligL02Xvx2nBvCIHqkxI+fypSb32Q7IKOUn/nUMzyskEmhyYPSh5zpesX7XZN+86MV
	 sByUAs1cr8U+Ht+4q97XFiz8cLn41ZMjuxQW/ZXL8q5mtbbc4DKuU0uwRNKPKJZxOecO0
	 23sarjIQamQzAqKLksAbol//GAbhc16oJABbR0xL+qSY8+DF34cw8S7Dj0hKSwB3MKeWQ
	 JB7Xea3+EbWa3c7YAVz5WVYb39IGASR4PMOkRnllIX+EOFqZeqs5HWgpEwqlXKNYOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
	b=09jtivdDnPkS7l/+D/Vu7LInamFVPu0Vnk3Prq6Rj/ZtfKuLIsKmyPCw4KoGhQWZuCUr
	 QxrkvuMneakhDS8s7cm/cP8zdILJF9VE6QQjQp6n0rijSxqU3V7WLJ5AEEOWMNeMwUZ7q
	 NFkiWE35fGrB72ZBgyQmlVYCfzZoRJmBuwePqD0glM2yXFKWnx/ISLrQZvBMcV6Derz+v
	 oVUsjdOmr3eybC12aSjN5lxTQT4O9VgHFtqSufpEkp8Ea2xrxU4IjNXloZtsz8gvXDCIo
	 ECUQ6uzCbW/tBL4tmKJ/mCO/l6f5KdGb6ccBclkMmaZVG7HZ1S4i3XwH2AnI6L4UTmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryvxUbkQ;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2274C606A683
	for <phone-devel@vger.kernel.org>; Tue, 29 Dec 2026 23:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2274C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryvxUbkQ
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3c9b204179cso21112931fa.1
        for <phone-devel@vger.kernel.org>; Tue, 29 Dec 2026 15:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798587486; x=1799192286; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=ryvxUbkQQ9epIGXI8NEgGt2Qnr8pemkNRSxEQ43255JQwtGnABseNOIdvJkCtn17Jh
         EtWoAWM960m56WUHn+qP3YoS2U3mNX826ghCPTBWW9mUcHb3HV46pT3FrokdaUaOlFUi
         puiKPDYOTs3jbIw/XG88u6uIstHNdSrlyX9SMhDI5ctGWysOiqkEtfj7rtLZecPeThkM
         Vw10D1/SdZFSejyzY0n9nlpjZ8typcqCxrhrjmCUCVyUHX3UVUP8f1w69BmlfIg9idDL
         Ly7m5qpdA0p5P9Yk6yjO1Zm8QvlmIeUGnxPo1bNld6APHQY7XiJrr+oQ8Ydaw+NU0v5d
         ia7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798587486; x=1799192286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=oocj6dwCCW7eQl/majMnn4yBC4/oSn5rmyK7HCy8guiTVBEb7chmcysISLgsvLygm3
         ZN/97+ud99BCA3P6SrCM28kZVvUoBWoZ24dz85bTdGz0Me77sDrJBx4BFUiPnKLmrvc1
         o6NWeSoOx6882i7bGGFOioCwjT9FwTy4yHC4VJPVRteYDl2CI9vKVmPEw9KzduzXNg+F
         /W+DDdPqP5WqtQkwQKpipgjCWMrL8BZppfprfoX2P1wrXqzLkAq/Nm6PnxMklcKQfsaC
         eP9wcu/JWadIWEArataPIoHV0/DfeKBo+hGRUOoDgnb1ggAVLJDjNyFPuXffwQv0iDWy
         q7ig==
X-Forwarded-Encrypted: i=1; AL+hErFTkrHtKr0WiJAoecM0N4U1CbSjyRPBRdGjceNjxhikSQSkGsiw+OIxDMF0pLc7dVnVuak1qRLi60Ih0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOxC/JY3YrpEYd8tTi9ZzOUzaEsql/Kv2MzWNMvavu+fmBHfUe
	uqV7UpmpDbe6xT0wj/9WGMDL4AogkrhO3tT4CGpCqS3DfkBRK/oSqzE=
X-Gm-Gg: AZFdTZdL7FodladVpW8117VHjAxZBR7pspPokZmBUM+zbvAYhFhS+5NyuCKCDQeyN0h
	jhzno3jYuzNZa3o0/i2S8URHpSSu1v8va3G8e7oStj96NsObddZKGcvBA+DzRm/o4akz0kFyxGp
	Rmta4QOMXPQCKDZ/ztMO2jri+/6aUnG/jRut1JWlhsqSuJ83V13haaidR7FK8LYzGeZjdavhTWm
	aESWorhYtCiFvD0UUi+a4XTpklprEgxcq0rNMnO79jTwqJ1v65xOO4565C7RlC3xuap9Nwsm9Y4
	JMmQlCRrYeMoJC66RzVEvVjfuucoFkB+wUNgVdnzcqXvq4G/Kurj9134+FMuvfMeI2KQyBt3rG9
	DVme8X4UPbUBugpvz55aNC9AZ2gj7yfUyuLVD+erZX4D83T88ODtx4mNhsoPBhQMY5ZAO/FVzZG
	okkDXBuizmR40aF6irjt2UZj3Wx+sinFaGlXR7YwCzDk3H800vlSmQV/PwT9xWLBN3iQmUl/kE9
	GO9P97kTxn1+Vn/wEkkq4CI0/KHXnnqiaU4MsbciCNlk3WCeCP2qTM+XraXjNuvTNth7WpeNJeS
	jsIcZ8B3zrgA1TzTdaS2tpVZ/ifI5/k1cCydI5QWWedz8YcDr8b4vA==
X-Received: by 2002:a2e:9a09:0:b0:3ab:40b1:c4a4 with SMTP id 38308e7fff4ca-3c1eff08f1bmr47833191fa.14.1798587486147;
        Tue, 29 Dec 2026 15:38:06 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c1e531bf5dsm54758591fa.4.2026.12.29.15.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:38:04 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Wed, 30 Dec 2026 01:37:00 +0200
Subject: [PATCH v4 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy M52 5G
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
Message-Id: <20261230-m52xq-dts-v4-1-2ed9f7066ec3@gmail.com>
References: <20261230-m52xq-dts-v4-0-2ed9f7066ec3@gmail.com>
In-Reply-To: <20261230-m52xq-dts-v4-0-2ed9f7066ec3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: Asdlerto Korry <korryasdlerto@gmail.com>, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0

Document the Samsung Galaxy M52 5G (samsung,m52xq) smartphone, which is
based on the Qualcomm SM7325 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000..dc2852bde 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1167,6 +1167,7 @@ properties:
           - enum:
               - motorola,dubai
               - nothing,spacewar
+              - samsung,m52xq
               - xiaomi,lisa
               - xiaomi,taoyao
           - const: qcom,sm7325

-- 
2.53.0

