Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.209.10.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290768;
	b=osVwWTEvNZwPQwUG/ArDz5Trm4UjwaygZlVUJduqhGACK2QyWrwG9DVOl//75gDC/XeA
	 kvQZIvK8sM2KlHbVGotYvMQcuZbMkbhwccf6NuwyLWuAB2D/pPcK4roxHX3gR5S3oQ/a/
	 wKFJYyBJeSZjd5SRISDzpO/ZlPo2gLY93J4/bmKcy+PRW4u6h6qZk5m/XpnPaCFBscxsU
	 vcmBJjmY/lOIMOiXEnJYXxQD/+kMESLFMX8BoAio4+cCSJSWLPoWjabqGqAhLfLvfEOfY
	 mqYXV4oEzAzpSuDToRBMMCpZ5bkezZZ6uOcI9/DX7FcEwLCdvE68My4ln8hg71Bta7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290768;
	h=DMARC-Filter:Received:x-libjamoibt:DKIM-Signature:X-Hornet-Cause:
	 X-Hornet-Score:X-Hornet-Verdict:X-CNFS-Analysis:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CMAE-Envelope;
	bh=yQG/QKLmxRRhzMioTBV7dlMQ9AzomAd1BpgimF5cgyA=;
	b=JQzqtXrFtzbA8WE1GHLvdAVAGu2p2dM5M0XRPJQZF01bGNVn7DJes8ODoSJSLPcXWO/r
	 j1CB3jySWVftrOVcSyImZje/qYFGNQERiUfoTCOyKGb38+f35vCerDWED27/9eB4Ko30d
	 VE0h5u8LnVbWF+vT6QIPpxvI8Tu5dVvdIZBxXgyW5jTqdtBBnmEllx9f9H+7K6U5Ludu8
	 wCz+zpDY08Qbi34ju4zD1+lW+RbLJ2G+xWaGLk1xwt4wjgII9e5dv39ic/6zJA4j+aY+3
	 Z/oPM6tJxRkl7ei9LMjxULPBhblrHHDfotgzdW5dzE8lWMksbQl9JXMnefaY1aYk6yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blu.it;
	spf=pass smtp.mailfrom=blu.it;
	dkim=pass header.d=blu.it header.i=@blu.it header.a=rsa-sha256 header.s=s2014 header.b=F276m7Dm;
	arc=none smtp.remote-ip=213.209.10.17
Received: from libero.it (smtp-17.italiaonline.it [213.209.10.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5961606A321
	for <phone-devel@vger.kernel.org>; Sat, 26 Dec 2026 13:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5961606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=blu.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blu.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blu.it header.i=@blu.it header.a=rsa-sha256 header.s=s2014 header.b=F276m7Dm
Received: from localhost ([79.33.110.223])
	by smtp-17.iol.local with ESMTPA
	id hRZYxMyZhmTA1hRZcxWcJy; Sat, 26 Dec 2026 14:12:38 +0100
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=blu.it; s=s2014;
	t=1798290758; bh=yQG/QKLmxRRhzMioTBV7dlMQ9AzomAd1BpgimF5cgyA=;
	h=From;
	b=F276m7DmqP6LujXwOJ8gJB+++FdOPkUZ5oWOkoPaGcV4yZEuKviwP+KfjgoiREYzd
	 Jbk6dRbLtlO+4GOJ3SxQ82nTdy1RkQFBpsedza2kev/NagmLxcIOy6zC23WMnF0g3i
	 ZUwkJDBS+kVO68MN+a7OM1wwD5dnSVOijJouWejpznbsKIvBhBpPmnXkoDy3UcHL8o
	 thGHsIBMMO/++Qtu477ZnxLKue+Z8rmWwKsQlgwjRo13/Nn1/m3bu7W/frXa/ZV8Yb
	 Y8lJupxXftGeKJuWt3O6ys5ju4cHT+0YIeDUKksyOcflxxlYX9J9Qx5Yv8/f/+u8gP
	 FYIIlJ/pE2UHw==
X-Hornet-Cause: gggruggvucftvghtrhhoucdtuddrgeefjedrtddugdduheefgeegucdltddurdegfeeirddtvddmucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecukffvtefnkfetqffpnffkpffgpdfqfgfvnecuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenucfjughrpefhvfevufffkffoggfgsedtkeertdertddtnecuhfhrohhmpefiihhulhhiohcuuegrrhgsrghgrghllhhouceoghhiuhhlihhordgssegslhhurdhitheqnecuggftrfgrthhtvghrnhepkeeuvefhgeeuueelgeffgfefvddtheeihfeiveelheeikeejgfdvudeiudehkedunecukfhppeejledrfeefrdduuddtrddvvdefnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepjeelrdeffedruddutddrvddvfedphhgvlhhopehlohgtrghlhhhoshhtpdhmrghilhhfrhhomhepghhiuhhlihhordgssegslhhurdhithdpoffvtefjohhsthepshhmthhpqddujedrihholhdrlhhotggrlhdpmhhouggvpehsmhhtphhouhhtpdhnsggprhgtphhtthhopeduhedpghgvohfkrfepkffvpdhrtghpthhtoheprghnuggvrhhsshhonheskhgvrhhnvghlrdhorhhgpdhrtghpthhtohepkhhonhhrrgguhigstghioheskhgvrhhnvghlrdhorhhgpdhrtghpthhtoheprggsvghlvhgvshgrsehkvghrnhgvlhdrohhrghdprhgtphhtthhopehrohgshheskhgvrhhnvghlrdhorhhgpdhrtg
X-Hornet-Score: -100
X-Hornet-Verdict: clean
X-CNFS-Analysis: v=2.4 cv=YeCNIQRf c=1 sm=1 tr=0 ts=6b2fbd46 cx=a_exe
 a=lhwtEWkAuZ+IgPvQ8WOroA==:117 a=lhwtEWkAuZ+IgPvQ8WOroA==:17
 a=mhE9KjFnOXVHNOiq:21 a=qtFQUxJgNwX68FJ0KjMA:9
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
Subject: [PATCH 0/2] Support for the Samsung Galaxy A70 (SM6150)
Date: Sat, 26 Dec 2026 14:12:01 +0100
Message-Id: <20261226131203.15121-1-giulio.b@blu.it>
X-Mailer: git-send-email 2.34.1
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
X-CMAE-Envelope: MS4xfBrfn8FrHkH4eDRmx/S8FbCrPMwCQLJ1bth9e9/zJ/pVWdRNxhw+Q+/VmZYlcQMmowya0zvU80XmB1/HzBA/DNGGv5YVLOG5abp/tEWgDDi+2UgsMZYV
 cy6RioDcV271Uzqr67qt9U/4UP4wHr1mXodUYIhcO1Ny71WT0Q7qvIXoEwP3NsKyv3Ri2iqUuu1s8/kBxqUg1UCiIX7tF5Wpc9emKbw+brPm7MLfh1Gc0owI
 FNGdR4b1F4VYAEtKrCFIGGsRiGaXKZdVX0V/L+UOs+oIn9NKVocveReR/Ffva0yOL9u4jiTVZrsXaRHrljw9KsTTNeCqg/ObsTfE+3qRXpZTDLee47BpVNPc
 6e6HrK7VDevgXTo3d0htqezfgrhqKIXcEDNj/Zi4HeBaGaERws6f5hfUPIyDFwVVOO3HqUS6fV30TV+95/eHp0JoOmszP4vOKrfAP78m//1QKNqSiW9xRswj
 jyagCB83uegKbwJgci7imcSRvABbXAGxTOpUC3J0Zf82W5Ytfa4BUKUdLqK8glQ1L9aG0cr+0sNdJRWS6PjDwP9lA658zIds2ENUWNHqxoTATC3m37yYfG7S
 rz5U5asQPvdGLCiLbYtpDla+VhJABnBG0Ij0Z4CiUk7SpFyUw07QJferYjBN9b5EQHA=

This series adds initial device tree support for the Samsung Galaxy
A70 (SM-A705FN), codenamed a70q. The device is powered by the
Qualcomm Snapdragon 675 (SM6150, also known as talos).

Based on next-20261211.

It is worth noting that the device tree drops the clocks from the
aggre1-noc interconnect node due to an issue stemming from commit
9b7d6b6c5cef ("arm64: dts: qcom: talos: Add clocks for QoS
configuration"): when the icc-rpmh driver probe reaches this node,
qcom_icc_rpmh_configure_qos() hangs the system.

Removing the clocks is only a temporary solution as I don't fully
understand how the driver works. I'd greatly appreciate if someone
more knowledgeable in those areas could help.

Kind regards,
Giulio

Giulio Barbagallo (2):
  dt-bindings: arm: qcom: Add Samsung Galaxy A70
  arm64: dts: qcom: sm6150: Add Samsung Galaxy A70

 .../devicetree/bindings/arm/qcom.yaml         |   5 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../boot/dts/qcom/sm6150-samsung-a70q.dts     | 645 ++++++++++++++++++
 3 files changed, 651 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/sm6150-samsung-a70q.dts


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.34.1

