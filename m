Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.245.251.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965106;
	b=3jwSE2hFbBNj7uYVz8023Z/k3eRkb5FSC38J/sooInj3K/FRYvxZ7Nta+fi8iLMi1zS8
	 BeRYm2Q/uBpIJ20ZgJw3XKOcNp6TWSJphtFAog6ZOlygLB7rOot5oIgXEjWZtp7zKAfIe
	 Otu+VuGDjgsfWLMInj0bRyvzqpOb+plrnjoN5CpjHcQEuU1y6q1dny1IS6fC8Yuj0F/i/
	 7+dMLFlOVwvxhyJRMIkWGNMdA0e9vZ7DyVOlNdsBdHIHlHqQzIcDyQJHiFAlo1bLtuIBS
	 BVABy5bod2adrq960xah1q2/dmtKfBRfCBQwRhTodVdTTljXWT+bPO8beU9sPMYAqnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965106;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=wmZsv9aD9aGAT5GYXaON/gbgN7mve4toGNFTQmDORU4=;
	b=J2uogcO3Uiz+meclnGix67ENnlaSWIHMrQSMTSaS/eJxHdPDg59UqOnZ57P6Hafw4qG5
	 2SIAx8zQeQGUGJC1e+UvblQ8EZxAhebWo6zSjwRqHKY3k4hOWEMlKVFkCfIN3+fm6P68N
	 haNmehQdT4H79QaCKYfk7V4x9T7wYqa8pf+/MX99rMH02Gk9xs4s0UC/fQwzj0SsQtBVL
	 gTEbIlxzb7LJAheeOuT317quZ35H2FARERlyxYiMOcrK4AZvQKRspbjMV4yEELxM2cnFF
	 QBM+iaOuVd/BQRyj4SmGWr/KvorOVDtHsrtyjZ9uZynsNh4jtV332gu+V9TVda1c7rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fhannenheim.net;
	spf=pass smtp.mailfrom=fhannenheim.net;
	dkim=pass header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=i40kslex;
	arc=none smtp.remote-ip=188.245.251.181
Received: from mail.fhannenheim.net (mail.fhannenheim.net [188.245.251.181])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454FF606A339;
	Tue, 22 Dec 2026 18:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454FF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fhannenheim.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fhannenheim.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=i40kslex
From: Frieder Hannenheim <git@fhannenheim.net>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fhannenheim.net;
	s=mail; t=1797965098;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wmZsv9aD9aGAT5GYXaON/gbgN7mve4toGNFTQmDORU4=;
	b=i40kslexQeZNLw2evAo7n+O8FRUn3EZD3MnrKUgW1AWyIqJX8LD+exwQkabNrtEng7DcAs
	J1dzKi4yu70qTURhG6qc/lc/QgOgyVustaP/16s44T+rimKnp+E72HCDTFeUh4yIMxI1fj
	L4502P1UXgtvILeGeDe6vi3JsfkB7cw=
Date: Tue, 22 Dec 2026 19:44:23 +0100
Subject: [PATCH v7 1/3] dt-bindings: arm: qcom: Document OnePlus 8T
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
Message-Id: <20261222-kebab_dts-v7-1-e4c102dfe4a9@fhannenheim.net>
References: <20261222-kebab_dts-v7-0-e4c102dfe4a9@fhannenheim.net>
In-Reply-To: <20261222-kebab_dts-v7-0-e4c102dfe4a9@fhannenheim.net>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Robert Oscilowski <drgitx@gmail.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 =?utf-8?q?Jean-Fran=C3=A7ois_Bobier?= <jf.bobier@gmail.com>, 
 phone-devel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Frieder Hannenheim <git@fhannenheim.net>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=744; i=git@fhannenheim.net;
 h=from:subject:message-id; bh=2c/ECDYCSDIOCx7SXqlKpymhhm1CJeAGi4LyzJSEbxw=;
 b=owGbwMvMwCWWw1h8YvtkuWDG02pJDNlaR6UezLh5U+axV9mOvgVPO2yCditfm8315N79FG8X5
 5sOTNHBHaUsDGJcDLJiiizO0yV/2FcK6+iH/1OEmcPKBDKEgYtTACayW4CR4Uza7DDRHunZR690
 RE0KFk731bvRnnbGM6Py2o9r7QyB0xn+Gc6cIXfV64Yyy4azWxjTrvlLtj5+5RokenTioXmzXti
 8ZAEA
X-Developer-Key: i=git@fhannenheim.net; a=openpgp;
 fpr=439719F83F79132C2F57FE216C0173C8B7931E53

Add compatible for OnePlus 8T

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1e..bfc05c4d8eb2 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1139,6 +1139,7 @@ properties:
 
       - items:
           - enum:
+              - oneplus,kebab
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp

-- 
2.56.1

