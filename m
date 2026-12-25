Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219666;
	b=U4VPkFFqRN1JrDP39M3MUStfgXXt2tRaeDgYQYxysUD7/F+MjVOchGFxPONx2uq/zgN2
	 IE/ofkKkEqymksgaOQzaABxisa0QtoyGx8cSMURFerbQCrRn9DcKfDvnm87shGiXpTHhQ
	 wq5UO5BpGNIrJVflrYP/Swoxe29FJhHoXap1v58niDGQvnbsmhaOOKrOLm4yCl9ktrSux
	 6oZ/cBNgaLfyj8uuFefpYJ9C7+at7OI7wODL4jJYiNPDdsw1iO82MAI90IQhzaJkCKFhS
	 JUXADc8GGbp3GltMSPiakdeki66RRekGe0Py8ujc6UQGcgr56i7tGl4mM3kQscL12qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
	b=ITblvQZPo2nP33zycbuQ4S97SMOIXHrbvOSAMldLjul5T9pfKBZ55IuxuIh3h4Th3CyZ
	 AJdGO99eXh6518D58mMElKjeQwTxmgmuRauDkj5760U8cmdzbYT9frhrSmJ29diL6gb9y
	 PD3CHnkc4JlTCMawI45mkfD9N2k4ayXvCc0Xx8JgPjGRe3IEL3AgyujUUZ7fz2fs97Opj
	 p4Bpss14BusR7MSLHqd2nx70i15lIj2+8oe0Lgc/jjRRdqedxoZf/pV2ryRsgKG9UX/7Z
	 td0RtE9SaG3FxMdL6e0eLAVcYBAeyMFjFRwgGM2rXSP+8/tbXVpUhI3cK8Adkw1X80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhFKKmaE;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6983E606A333
	for <phone-devel@vger.kernel.org>; Fri, 25 Dec 2026 17:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6983E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhFKKmaE
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so32232501fa.3
        for <phone-devel@vger.kernel.org>; Fri, 25 Dec 2026 09:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798219664; x=1798824464; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=WhFKKmaEeNumgcL3YWqY70/d0Il+UPVUZc2QXROwUzdDfzfnuD4w2l7lAnJSgwvBF7
         UvmlFNbylAr7hjYTqq/pHucujKiGdgWy7w2hFhufLSCjUbQTRSGX2uYyBoXrJRcT6MVh
         IERNH2w19gXHIhlmMZgxizgrZGfHLbT322V5oZdW30vennKvNFhO0fYJmoZfnTPQBDQE
         8MUmMp6KYepaBfSoXum+9XLebpyTgmT54SA4Mt1uEIzHltnzVZ2HL4nKrifpFzGp6TQe
         g9C7VaoVSuKcfhu9/htGIeUaRgIlX4dS3114rkpSfWB/4iBk0/x3ccW3ajxcAS68d474
         WJpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798219664; x=1798824464;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=DK88zf2LrPp20CYNhkGi2MtmaFdb2s5b/P9aJooszCDvVt1EeUk3lmBD3AY5xvjYOF
         rzU3VycPXJxYsmQgLiKRS3Z4jIMkE0jC4nbcrE5/4xAPNVOj9k9hntfPDdyhSiW1rRDv
         q7QyrXjgU8LOOByZe9ws7UqPKS8Zk9clY8xwsh5vObUJOZHev4ZGP9wdEzI/rE9wI5pQ
         T6sWFHdwAx/5aDnH/LikdsLIJ0Io9rV1ihsrpCQeZF3+b8c4aAqRWWqaAFVn49NBO2py
         2Ye6r59bHarpKuIDmxFWlOd53a1qBWQjmy45XOVvRL7iddmOCAgNVu8/pWlf6gjHBIJB
         C4tA==
X-Forwarded-Encrypted: i=1; AL+hErHcTVKav21lwvlXdxMgCAEAx/KdnaErZJsldEF8nZqZLTnUsV4lYy5+zpJQqaA0hYTIFocoi6CICFF22A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZDDY3s7T7JfFL3Prfz/WOF5FdeJJYLWA6CPSklElu90j0Ir/U
	Ye3+IWrSk2jsYpur3pqhH+0nKVH//1BsLNWqtsJM/Z/lqsWmQqYaxOg=
X-Gm-Gg: AZFdTZdJ7eYTJ4WLNVSpaA01MtTjkjIuRrsTBrNAPsuhHsUV4xKhovOz4FOpGgLocdZ
	CxBBQEtT/6C4uH5HjTyxweecRGTxXgTe4ta3E1pnwzj02INNeK2RBjakdTtQHXNZtfwKML+DpDR
	v7YubSXUQTQ8j1tjF4vslm+KRrVGDacvXJPVxZdIY8+mA7MwHCH+Cu+UfoaivGaqLjQnZ0My0UL
	Xj2qDy0TctsldcxO4DMZFk6aLHCt8c0TdKWQQ/5vLJS0zZG08NIqxEFIVxCmUH7QKX0D7m4cc+Q
	wEf2Gdg6GTzzIJd7TASxzwBabef51uwvC9WlWpCnj8C5+oR9x6Tf25+9WjPnhZo5ms10uZ1tAaX
	YcUhISMCYGmSICwJ3ZVk6jB4bN2CigQAj0Eq7Ah6WmIIQ7nAyh12wjIzIW1QMDpJNLO2Wj6jgpQ
	qZbnB9Wy95kFXKD7/lpMIUOSNFUXGSu3+iVulwZG8sjoLFT5x2WrFOAvG00kb8+9Cu/MYB7rVE0
	Q06cFGijn2UzFjUla43Dqq6ko+v6vH/tBW78XnSK6UAl7jmflcG/00ppMmcGdFIqyqEQkf1Kzsg
	8wMG55uKZz3Zdyhwr7e8q5syOPK6TJdcmh1+ZSixnj9OOwyC07eYpg==
X-Received: by 2002:a05:6512:108b:b0:5c5:d919:96a0 with SMTP id 2adb3069b0e04-5c5d91998d3mr904640e87.35.1798219664508;
        Fri, 25 Dec 2026 09:27:44 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm5198371fa.25.2026.12.25.09.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:27:44 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Fri, 25 Dec 2026 19:26:38 +0200
Subject: [PATCH v3 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy M52 5G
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
Message-Id: <20261225-m52xq-dts-v3-1-5adde9c96384@gmail.com>
References: <20261225-m52xq-dts-v3-0-5adde9c96384@gmail.com>
In-Reply-To: <20261225-m52xq-dts-v3-0-5adde9c96384@gmail.com>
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

