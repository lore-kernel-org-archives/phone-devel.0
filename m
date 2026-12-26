Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.209.10.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290772;
	b=LMPbOgm1MgHpaL40elmDDTcoVmYzDJ3i3sCAr0D8OpyR79GSpORLpaoSQM8v/wxkzW7z
	 93QEGkrETaE9YJ8AmAAWath2djV3qr2B8llPejAk+nhujs2S1R2t3VBr6IjSoK1o/35oZ
	 a6PWjUn/6fs2NRNc99NH3cN4OJalWyHnQfRWn0RRn3F/iHwm5QJ3MWygx+tDdbslAS5Q+
	 eqvim1dsbSEToQ3t9Ms5au8Cho6CfwAm5r6Lw6+Jb+Hu7yxyJ8Lai1LGa+7I6nWIrgzwu
	 nyECGg+amZEufak9Jrt11g80YZIpHZ3RDBlEH5A7Xq4Dzj8t32ZzJ/rtTWfrDUTe7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290772;
	h=DMARC-Filter:Received:x-libjamoibt:DKIM-Signature:X-Hornet-Cause:
	 X-Hornet-Score:X-Hornet-Verdict:X-CNFS-Analysis:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=UoQ4OVEmN2/olm8dAWDepJnT4fB2F6NeLMW+TN9lfaw=;
	b=cQJ3Jhdv9V3X8lsFyw5JxeHCd4jgGAhZYNjW8fun4Gm2K1xSQAlNZlpwKOaeA75gqMRZ
	 bdrDguhrdqKpeav4RDulfPXI0GXifImxe0icoxoMru6/42dum/yuNmOqUh300fHNq51KS
	 AVGaf5EkrXaHA/bIUXll1JSWYSbQUucDMDyWoLPGTaHpqt7eZcIHNcTTJWNKRhbHJhLMp
	 uwaae5l1llfbE3YoTttlCfba4W9m+QjLz8ANle9CCFhjxoi3XsCzaPCzMuUZi3pkJHfGS
	 YThpwkbaRmL5XAAsmwHdVR9u6kyD+kSUz6wlQhs2DIWwpEW3NH1sFrJonufEk9LPO0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blu.it;
	spf=pass smtp.mailfrom=blu.it;
	dkim=pass header.d=blu.it header.i=@blu.it header.a=rsa-sha256 header.s=s2014 header.b=9MbqjBSN;
	arc=none smtp.remote-ip=213.209.10.17
Received: from libero.it (smtp-17.italiaonline.it [213.209.10.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F892606A322
	for <phone-devel@vger.kernel.org>; Sat, 26 Dec 2026 13:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F892606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=blu.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blu.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blu.it header.i=@blu.it header.a=rsa-sha256 header.s=s2014 header.b=9MbqjBSN
Received: from localhost ([79.33.110.223])
	by smtp-17.iol.local with ESMTPA
	id hRZYxMyZhmTA1hRZixWcL1; Sat, 26 Dec 2026 14:12:43 +0100
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=blu.it; s=s2014;
	t=1798290763; bh=UoQ4OVEmN2/olm8dAWDepJnT4fB2F6NeLMW+TN9lfaw=;
	h=From;
	b=9MbqjBSNp9LJZWmp0zRnhMPsS3AWzqRpzI9STUwMlsCmPAZVw3D4GRvy/EByCtj9c
	 kBqzT2TAy7+XcTbUJSSIu/reS15Mwi8c/+/dhpfXNLNrkFIVW5IggodFm1+CvNEo8q
	 4i31Pm1NKuaU8ONyuq2EjvCMETyesE6fTA8ER4pocbTFiwg1Qt5cQvFaqVFGB3AsPF
	 5rMvSya9Ds+2cjSRZbU8kAH31BtNwOjBeEdrFuGsRYBzswNXgltuz31huFFzQGS4Ub
	 xQq+AyTD2VOi5ynU3b9Okgh9XlTSu6hO+VNy2EAO/SwE0gsabW1mMC8sGbxlEJBUSH
	 Tg44bT6bqWoqg==
X-Hornet-Cause: gggruggvucftvghtrhhoucdtuddrgeefjedrtddugdduheefgeegucdltddurdegfeeirddtvddmucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecukffvtefnkfetqffpnffkpffgpdfqfgfvnecuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefiihhulhhiohcuuegrrhgsrghgrghllhhouceoghhiuhhlihhordgssegslhhurdhitheqnecuggftrfgrthhtvghrnhepueduiefgvdelveetheekgffhjeejleeiteejjeeuhfffhfduveehudevvedttdetnecukfhppeejledrfeefrdduuddtrddvvdefnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepjeelrdeffedruddutddrvddvfedphhgvlhhopehlohgtrghlhhhoshhtpdhmrghilhhfrhhomhepghhiuhhlihhordgssegslhhurdhithdpoffvtefjohhsthepshhmthhpqddujedrihholhdrlhhotggrlhdpmhhouggvpehsmhhtphhouhhtpdhnsggprhgtphhtthhopeduhedpghgvohfkrfepkffvpdhrtghpthhtoheprghnuggvrhhsshhonheskhgvrhhnvghlrdhorhhgpdhrtghpthhtohepkhhonhhrrgguhigstghioheskhgvrhhnvghlrdhorhhgpdhrtghpthhtoheprggsvghlvhgvshgrsehkvghrnhgvlhdrohhrghdprhgtphhtthhopehrohgshheskhgvrhhnvghlrdhorhhgpd
X-Hornet-Score: -100
X-Hornet-Verdict: clean
X-CNFS-Analysis: v=2.4 cv=YeCNIQRf c=1 sm=1 tr=0 ts=6b2fbd4b cx=a_exe
 a=lhwtEWkAuZ+IgPvQ8WOroA==:117 a=lhwtEWkAuZ+IgPvQ8WOroA==:17
 a=eXeYIlqptlPwRABy7y0A:9
From: Giulio Barbagallo <giulio.b@blu.it>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>
Cc: ~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Giulio Barbagallo <giulio.b@blu.it>
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy A70
Date: Sat, 26 Dec 2026 14:12:02 +0100
Message-Id: <20261226131203.15121-2-giulio.b@blu.it>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226131203.15121-1-giulio.b@blu.it>
References: <20261226131203.15121-1-giulio.b@blu.it>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfNspkFnFSyddjsqT1Z3huR4C7VmQj1/EIHKctQOHASNCsrdIlZWPJK6m6tqInDDd6sHS1ofUBypDbEbh5hthEwZeA8KTRrXZx9F3cNhTV6V0MsNlv5Kt
 UidLrzNwQWW3fUCoM4Nm9f/ze/xlhDIdik4pqT+ipA07Y4jgl25Q79Sfw4J4qAmbe0dW+V+ay6QD9pYWg7Ugl4pcWCKle4KSQoBxxXV8rOfAdJB3uwKpPNUn
 WEKLlwgNQSn2ITTg+SBaT0uLgbaYILhGsqwMBQnDmhY1SF0/xb/dOy9wjTOuAekTMY4PE1UP9zHsq6eQoil8XlNMduXzpO+y/j8puX6/GgUl2Js3DqFrP5IM
 JFP8+wDKwZP45i6SwCRbUa4PuU4DDk0QgZA4VpT3ZuTm+YxlltZ4MQS6RSvpWVIEQ3tx84K4JadubXOLpf2YNYdy9HD83pGfzZtJ0/cUgwxk82vgcYSdSFTL
 a9T5Qt6AHyyXQ6Fjrr7RrQH2C0gf0Ud+wg5rz4xIoYbgShb3Qb1I+5BQvhDlvyl3HzCdHXdxnXezPl9VwPI8J1od0PKhgpSBqgSCvSa6wiDoOOaUtYJD2/pF
 lSlGAqOF43FuV5fOAdf+cwm3jVnvohy/VrZjPmDQYXvyhjaSP+hSFK1F4ENvZPuAeSM=

Document the Samsung Galaxy A70 (samsung,a70q) smartphone, which is
based on the Qualcomm SM6150 SoC.

Signed-off-by: Giulio Barbagallo <giulio.b@blu.it>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..a7e4ad16a436 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1127,6 +1127,11 @@ properties:
               - xiaomi,willow
           - const: qcom,sm6125
 
+      - items:
+          - enum:
+              - samsung,a70q
+          - const: qcom,sm6150
+
       - items:
           - enum:
               - qcom,qcs615-ride
-- 
2.34.1

