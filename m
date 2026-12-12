Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797115399;
	b=XyRVtGWqIcd8NkVUvmw0b2q9GzXxBhE/SUn/E0r+LzdMkxOoFDf22+cH0Mccob9vGSYX
	 Lin6m0UYggRRT6p3ADALbXybGYpW30VI+w9vqu7xc6dvPYTNE6DBNMqgSmJT4ZC8EOY1e
	 T+vG4ttWWmjWKFXiaF1kin98rkTXvBGsP+C2i0kfoQj2IpHarC/OFGLVb6l2iweyoaRb0
	 VjRM2dmNJaPkjnWvslo+lfKTvoOPnchN0Yt7S8YX0UPhsuVc3b14/h+xDdtqsQ2NEZJsx
	 OZCQTy/RN4H6AEkCd7405hLEtqMOiS8DtHfMtdqKUdJmng9bL9yWtftCmITAceIog5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115399;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kofeEqJe+IKPbFaQFoOoysFvWDU7YAmUUT5ECJK6Sqc=;
	b=GQaAydaH83L+fdgZgQ04BjWhjlXcyduB6VzaWaoeHMBwRLhE+Lqzenoxbg+rCbdEWpBo
	 NCprALQKcbgrLU78dMYAVAGOU34w4XF7SkkG4i4g5h2MVv9aK2yGsJi954G/m8unwnOeU
	 1Alm+LCeZW8IWVNhT6uUfHhHHJ/0ADuXaSzpCv9WdQqjuqi9UKsq+H1Ce946rN8GJiR2J
	 hGYksK3cLuiA4ywmFWdhFTlksPHvIGspZ6l40MV+vs4ooRAg+eSAzmPpMnqYGKIV4Aumc
	 GtZFyQ9f1v5ZJUm5H2+SpscWKtgoWcI4XdvV+sNpe1WEfWDvS3aaiTushX2iFUAWvBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhI3rkir;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1C2606A31D;
	Sat, 12 Dec 2026 22:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhI3rkir
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797115399;
	b=Qahwed+GqfijS3tFbtveb9XjBXePq0u93jjzOsycMgSYgRHscFWzTji0GI9y8LQPY2mo
	 ogLYzb4wbsPv36yzRcKn+/bZFUkjCGWg2i3gj+HhipgRk9DiIWbYYr0FpjVuLqP4z7WWy
	 AeSoOEGvAKuR6ib86cX7ti1G8Lsgu0tWNObJL5Kc4S36UI1AjQDYGiYy+f8GezFOSmZp7
	 A+M/B0GS6lSBs7mBuze0hTzzuAjJm61BXtTAFXzRPV9T9CI6I6ZNWqnrBdY39keke49QH
	 FB4DX5TszcDRp7hqwMeZPgUG5/SsM4wAA+WgB4wiI9hluqm07xh5HHQaEb5YD8qsSPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797115399;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kofeEqJe+IKPbFaQFoOoysFvWDU7YAmUUT5ECJK6Sqc=;
	b=RTbRdseSG/IHb5c4GZLKl7hyM0ULxUqDakFUew7BEsO/9Makstyik2eH0eZLjJ+CcNWz
	 JZPVoe/LmwKmRG9jJGnPojz2+fDAajB9R5fTQs/aP5H9cxsQMWUk8QFwc1l7WY/Z2w3XU
	 lPgiiAyrx1lg4SkN2BKx5ri68qHyb84kWPnV+A4hhikhnGzkgEChPf4ComWgUnI/O3AT3
	 5iIPnqXonnEiRxax4TzWNOaDdQkZ/1MxaJUvFvd6TpsKlCz3AMLFpQAdA2TCDsL+kFCoA
	 xCpm2Unu/NMa9vF4BmxHfhAbt3FbNPM9bvY4etp5U68emOWYeHcYcwRdHSzTzMtUFwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C57421F00936;
	Sat, 12 Dec 2026 22:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115399;
	bh=kofeEqJe+IKPbFaQFoOoysFvWDU7YAmUUT5ECJK6Sqc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IhI3rkirIVQqmwxsXjbv1/BptgFe0aFCpnGYm+mvjV8B8VoMUsMbRyv9IYtLjNAHE
	 nXg6EVBHuzS1AZD1RGvvZSxwcGVF7DBoQf2iAEp2jqHmyi4CJLSod6kde2EIjdUR+9
	 Bdl2HzlhRe8GLDjHhmfP46cFssPg4e+/CuweAxSG0k5IYeLgbmaj5tl0qTqJfTY5cw
	 FSJ2FxwWi5KxB+OiDpEJYLRsEd4Wl9STZZ83jGPW0sjpy4o3Mg8zRQ9yF8SMMExLjr
	 2jxXyvtw+30Oq2Wvrsc6o0sMrrD0Pm+88xeSpHsT1N+pzbVD7GdrSEih0+U6cycWeP
	 Y9vz8cLGQ4hBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26362530F0;
	Sat, 12 Dec 2026 22:43:18 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Sat, 12 Dec 2026 23:43:16 +0100
Subject: [PATCH] arm64: dts: qcom: sdm845-oneplus: Link fuel gauge to
 charger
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
Message-Id: <20261212-oneplus-link-bq-fg-v1-1-e76962a874f0@ixit.cz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTuJ7QKCVzEubPsDo6RgxxoSw
 t2psPwW762kSAKlW7VSwk9UplhgLhX54Rl7sIRisldbG2ssTxHzmJVHiW92H+56BtrG+TY0IYB
 KOCd0shzT++O0ZveC//5PtG07GPWR23YAAAA=
X-Change-ID: 20261212-oneplus-link-bq-fg-ee97bc9d7dde
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1072; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=cAv+Y05vKrjue6HGQnN2sIOoIOhOUmuT37rirMLqs9U=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrHc4Fw6WPRsP+DZTBwfV2nLk9J/W9c858pxIg+
 clICpArE06JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCax3OBQAKCRBgAj/E00kg
 cksFD/4oVcaxiJ9K2miIpl4i7mx3nrIDARB64/vNE7nQjYImK5jiDGxLZq8Wm3ShKqJ+UmaCO6Q
 z/7K3jEBlgKC9QMrdhgYzdl/vfqY4nkTAGXWni657SD7cNp9DTjBcy/k5uCPDzpCvJoKGZIPByG
 KI8oXoHUhUDwxtmT8/jcM4t7rO4AjVeysb79ZtilBVmApj15AM21RZGGAkezriO+C8wQmzJ2fmj
 ahEY9nqAUZxXEfHQpq8+2kLjQM4t8Hs1y/dWe/tZXImYQApsss3WIVwFu5BYoa0n+8nZNlvI410
 n0lq1bxdloDFmIb8Jv3RaNjaZDl7krsrBMVO+YiNTktxHcnURObdEYYe+VmvePJGKDOzyXOjqYs
 P5PS42+ZemOjsrdFTLAtKydQyi+FZZvwoWeGpN1at0DZIXCVrUZBlpPtZPs4d49zV6LJP5k31Us
 Q9Y6vH6hijzJcGSLxOwfPbbJISi0AihtKPOoJ/XNm4n4bRcbRM8FUgf4kPqhfeZCMj6JZsLfEKx
 s8wmlUOEbGJiey8JBc5BKmQkYKiFainGdxvMvnAbqQbezYuOjp074qMpCkXEA1gpKgjZFxIa+nJ
 pD6qKbqcjL3DlXPkjqMw6UQuvY6U3K8BPFjxb5ClQkG/nlvgSwyztp7/SjOnQK5LyiUmp2EXzY/
 gjuY5sxYfqXW63w==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Reference charger on the bq27441 fuel gauge node so OnePlus 6 / 6T
receive external power change notifications from the charger.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
index 4996ce24fee36..a42beda065703 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
@@ -506,16 +506,18 @@ nfc@28 {
 
 &i2c10 {
 	status = "okay";
 	clock-frequency = <100000>;
 
 	bq27441_fg: bq27441-battery@55 {
 		compatible = "ti,bq27411";
 		reg = <0x55>;
+
+		power-supplies = <&pmi8998_charger>;
 	};
 };
 
 &i2c12 {
 	status = "okay";
 	clock-frequency = <400000>;
 
 	synaptics-rmi4-i2c@20 {

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261212-oneplus-link-bq-fg-ee97bc9d7dde

Best regards,
--  
David Heidelberg <david@ixit.cz>


