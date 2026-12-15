Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355007;
	b=pq43KpFUjKOjlnmDljdDh3s7A+h/Y/CnuNAIG9v0LCaE/o5VL14B8FszRJ2TCER3tg5c
	 yXQk4qXiPZoDw9/2J3Zd5fUYWAO/Zm+QOru5lJfyIhOWU1P7G31dU7dVyjJ9uzF2qvDsh
	 p6snMneCLAVhSnWDIsyYvjnxDJFBdE6WAHuu2z9Z4NcrVBg3lJzgAu+purZIMagSc1dTz
	 fokB5NM5PxnHbbnEgW0cAR5iIrMdfF5Z5QAJXNXYcrL43cE+yw5RuEVUvu4W85kMkfMku
	 bsHLMklon70K1xFFiHcpIplw2B1f0V8Z/IZ4wOZvCpGZ3t5OKKBTTjP1APZx1PqGsjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355007;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=eFRlx34k5tmipmJV0tflHhqo60VGMsNuzydgOTxzphE=;
	b=MsiESd5kEoCoN6D8OeDOhyhtQvCWlPWBdvj4X5jtLDMhduaiSekN0n3MEzyMXnWh/qW2
	 p4TL2f78ErQUonQzKSvLcRrBmpIFTi0JMqPnvxofb4KPZyEh2qMjSd7sa+vaPJOtrcXpT
	 W1ohcPDSQ98CHBjkhvbM7W29DtLgLyaigXgxZ4YXXbwZKGFTZEKqo711hN8AL8tIY6Sab
	 DOzw3rxsfFLhYsmjhXIj+Gxw0Lknrl3yfrImtxKpBQuuAn+Xg7z7U2MJtth/Bn7ngtoKO
	 1QO4TRg2QGOttYYFinkNQ2vg48cLkOUCmBHcmSIKX7xB8MvBJinZz0PkjJdrD8PH+Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzrTGkXj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFCE606A31D;
	Tue, 15 Dec 2026 17:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzrTGkXj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797355006;
	b=1zeCQL5XvgSCVqzYt+lXV5J2+lIdsgjRzPgvGhtETYq+P9uHDvzeknCttZ3vGtWggcn0
	 TbuiVLgKfxIctWjOIMmO9ZxiAOfT+S+1LGDi6UfKziBzuXlyhNYoCfTnnIAbrgbU0ujPu
	 9fEbMNrsSQlTRurrIC3j+m7Q8LCb2iIshGT+eQAxmZl5M3wi5ImfOj/bBYvSdpFqv1n5L
	 cD7x7+O2sRe31oybJv9MEEM2fPRkXaaEmpr0rSCnIQ5TRlSnwvLtptQtSsCIe2x1rSDNP
	 pSF0k2c9sWaCaBf/ELqjT4HFy6cYcYubpHpzxdnefbOONm0P7kxUgSK0MCd9WS6O7eQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797355006;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eFRlx34k5tmipmJV0tflHhqo60VGMsNuzydgOTxzphE=;
	b=zK17Cf225NsUnguMbyTxMTOBGxnVUt6ztGonExRB2dQj6GrabjvTfrWh13Vp3E8T6l2I
	 lrlCEptFuPfy7q2TIEEJUwBYBzYRIRxxbXgqohStGD5v0oDEbpHccI0iNGPifETUNY1+X
	 +LC5JuqeeQQ1iJh0Sa/UNhBKWHlqXVIaZeAndep9Chrx1KOiOqVmRgoFyXt8zduixwtUE
	 tCq6LqoJQP88e52XjS6W0JxY6AUzHzoe+nJjRi5+YWdOzH0ot4xjHttIuTb1TCs8+ieE+
	 Aqph22Fip257II7D3FS6edl4LPXc3X9joQOWbz4QFjafpEJ1vB4ZsvLNclAeXV/D3og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D8121F00936;
	Tue, 15 Dec 2026 17:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355006;
	bh=eFRlx34k5tmipmJV0tflHhqo60VGMsNuzydgOTxzphE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NzrTGkXjIqnID82reZe06JH6nvvXUW9Vck2/KUQRaV6yHaLP3HCH8emv9WLSkjoMC
	 zIW0yItR7+b/DHREpPxq0aubnY7Pak6Weks09XR7OExM7d8X2CQQ0aayQmIlQcfHY5
	 zmytBliwK2QPAKUhoMZ6wX9e8Av935Ngvvyh4lAeGyZ9qYe1ycmFp/cfL7TxALFeA4
	 Lz/li/iS5ZblrkzpKq1L0jlBASFCDsdz5ODs3AYETEQHrAGkihk4vNWzhgBrwdD2hB
	 mlRP11JfRnGYQfS0hGAe94v0qS2HACsMuao9Swm7ZMFnCLGQYRuXo2W8uKLeUcuf2/
	 w4jg+Nb1Sru9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A107A54292;
	Tue, 15 Dec 2026 17:16:45 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Subject: [PATCH v2 0/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Follow-up
 fixes
Date: Tue, 15 Dec 2026 18:15:59 +0100
Message-Id: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OwRKCMAxEf4Xp2SilWNCT/+F4aEuEOhY0qYyOw
 7/b6g94fJvdzb4FI3lksS/egnD27KcxQbUqhBvM2CP4LrGoykrLqtzB48aR0ATwPERD0EWGs38
 iQ6exLlWtbNM4kfI3wu8hxY+nH/PDXtDFXJgd1jCCJTO6IUt3N4WNoaBrOE8EzXqbTYPnONHru
 3CWueyfMbOEEpSWqm1ti3LnDn0w/rpOL8RpWZYPRHVIsfkAAAA=
X-Change-ID: 20261209-upstream-ishtar-dts-fixes-d6e40343b77c
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797355004; l=2321;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=7rl99KSv8Wbzv9waNcRsmy4z0jD+iruAhuolZnU2PkU=;
 b=Ck6g2SRf8afz69IpoNJjJKLUHv3Pj4IN9/7oszsrry61hp+VmtoBOWZLB3n5vt/7tTnhKTxec
 h9tsvvi53OCBqQu1Y4e4u0v09aD5rCguRdh+3X1WH19PMiRjdSqsA4X
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com

Fixes for the Xiaomi 13 Ultra devicetree applied as d8c28a57051b, from
an automated review of v1 [1] that I only acted on after it had been
applied: a reserved-memory overlap, the PM8550VS PMICs left disabled,
the PM8010 LDO6 input, the sleep clock, a node name and a stale
comment.

Tested on the phone: no reserved-memory overlap warning at boot, the
PM8550VS temperature alarms and thermal zones are registered, no
regulator errors; dtbs_check W=1 reports nothing for this board.

Two points of that review do not apply to this board: orientation-gpios
(pmic_glink_altmode sets the switch orientation on every notification,
and GPIO 11 is one line of an I2C pair here) and a vcc-supply for the
FSA4480 (optional in the binding, and the vendor devicetree names no
supply for it).

[1] https://sashiko.dev/#/patchset/20261204-upstream-ishtar-dts-v1-0-b11242304cd1@gmail.com

Tool use (Documentation/process/generated-content.rst): these patches
and their descriptions were prepared with an AI coding assistant,
Claude (claude-opus-5-5), which also ran the tests on the phone. I
reviewed them and take responsibility for them.

---
Changes in v2:
- Split the last patch: the node rename and the comment removal are
  now separate patches (Konrad).
- Dropped the Assisted-by tags; tool use is described above instead.
- Collected Konrad's Reviewed-by on patches 1-4.
- Link to v1: https://patch.msgid.link/20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com

---
Zhongyuan Zhang (6):
      arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the overlapping AOP image region
      arm64: dts: qcom: sm8550-xiaomi-ishtar: Enable the PM8550VS PMICs
      arm64: dts: qcom: sm8550-xiaomi-ishtar: Supply PM8010 LDO6 from BOB1
      arm64: dts: qcom: sm8550-xiaomi-ishtar: Correct the sleep clock frequency
      arm64: dts: qcom: sm8550-xiaomi-ishtar: Rename the VPH_PWR regulator node
      arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the splash region comment

 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts | 49 +++++++++++++----------
 1 file changed, 28 insertions(+), 21 deletions(-)
---
base-commit: 6c353dcfe604092f223c2b4f133925a1c4a9d07b
change-id: 20261209-upstream-ishtar-dts-fixes-d6e40343b77c

Best regards,
--  
Zhongyuan Zhang <zhongyuan026@gmail.com>


