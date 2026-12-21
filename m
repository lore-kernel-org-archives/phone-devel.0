Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828922;
	b=2mUQhhgEu0edsXLG7dgvrM1Rdw1Eavmi5oV0FLIWPeeDBCsQDU57TO1960uZv4kSthYL
	 QX2Q8OqIc9YdApGikReJrHdgbtJarXX94+aJzHGLRdBon2nsTwRxWQ9WE14ObhgD1i+ns
	 3tNhVLJKnI96a9rfHtzTp/hTFkCs9cc41h88V5ht3ziFwP/KlFg9d4qJED75mia5oMg1s
	 3syoZMrkQntHoux26Ku/dGoXOQYanPoJXPBkk6BfwZrhqwCCf84akNjZb51oIQB2fT7NR
	 oS+JeOtDGVbzJDUOSz+ebepUWUfHT9SKQhwGsJTSwy1mts2wjA3czFve4p/DYXrIVKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
	b=I1KVskU0QTJWg9DKL3r3PtpLDAdRWTNCJ8+9BP8q0/QE1UJenoKQEQazEfbQ81D+kRdR
	 JAuIzoxTmygQNXheVSIiVc/I75UZ7gR9ne7g83Jc1RXDLipcy61W6XoHwP1dgpNYyaoKy
	 s1Eu9f8IWwPL/d0YgB9+xtI1m66b79UfhOYU0+EzOrCasGES6ZK02RX7h8Fk6KQsvDOXX
	 +Xppp1B6E+xaIXrwnzmt2iBeB0hTbUqQGlSWC26BwLUJNKCTAUqiZdVgrtKauY0/RREPu
	 xIkCECq9bT4lNDUQ4Z8tpsvNc7194vjEV/VgejrETVGQtbIGONzFCUopCz1uBpRCKWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="vZXJ/e0Q";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20FF606A332
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 04:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D20FF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vZXJ/e0Q
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38abd922fc3so873183eec.0
        for <phone-devel@vger.kernel.org>; Sun, 20 Dec 2026 20:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828921; x=1798433721; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
        b=vZXJ/e0QvmmeGsNmzwoXueM6kKdtisSRXDRHTAW4vBvG4UUODR/g/xL2p7Oskt5M0M
         lAVKEg2qjo3SmLcRjbVibINmRrhTrveUafwY/ieCy3auUik34ZbVf6ASWdOpINyrQVJA
         q/z0GSbttQ/Y1cs9YfCcZJBo4rcPBkimw27eq9M/zbITc9jE2lNHVvDnw3ie6q4B4Hyg
         YiwZI9fGdVOTldcqZobP+bvhKe1zD0GrSVqlqmaRAvzk47lxBLXEVwrgHU36CpBCx/qm
         Kj0lecMlYntJwFboEDCQpq5uYFq6qIDOI36JaimvG0GpDxBpsTE8z3eDVtSETXzNZU2g
         mnXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828921; x=1798433721;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
        b=N9/6pCaXJPqj33JHpl053VhJDmWD27ZnY4yOVi97eOvisFQStmHE85VBg82+fzxKsj
         gPCL6VNOqZxjyEYKHVV0Jgd+Ok4j6bW9z2Xet2/abfMEOBSmIUCRdtOq3cbchaUl8zNG
         c8uSJOwCu6pLL2DdkvOsvKT6n8wnFUvP5z82ZUDYm1EEwNfyDyCz+VwkNFtQW9YO6Dm2
         BGdeWY/jvO83E8qguJ3I3z9RhYGKhY1H9btRuuo53yokx0VDMm7G7LwxybfaO2YaUWSK
         +qhLpLDaIFtEMOfjbCS6ni8lZEakj3SX6MHsN57hsomdtFbUMpZizfQ6CAM+5FQ3H/OT
         ddYQ==
X-Forwarded-Encrypted: i=1; AL+hErGO5LavE8/gdBt3W0qBkTvohGpeJn4zmCSdVf0AqCq9LuE9SDEOnSttNw7QimjHmjOoI4QMv6QxlmEvgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmzI9RnhNcg5GmK2JgnzQMfGoNGvB9AweE79tL8lJFyzY09oqq
	vL11LIkQ+2KOxtifG0W1kMQ5kY0Ug7XpkQp7daAMepcV6FK+yLDjz7Ykt412qbh9GZg=
X-Gm-Gg: AZFdTZdLm2v/6eG9ResGtxOd1fcygMRqoZsfqfy1C+yw6O3ax9Y+WOPVftqEAhPi5VP
	tLIHRo/FAckvfYFYFWrJWbQdw6nM91sPfdPMbfh/bNvmbkIRHXQyPGN0HV6/hlVXZ/M7A8OXSCb
	czsXkRR+rUB9F+r4zDGTJD98NtsbjiHcgmrQ69FIVxT/YJNz7JvgYu5jScfVeitI6bKTPXb5iJ/
	L8lD6JUO30I0r0tKgLEu/ezIvVNglZh4A8ZrekQ4FsK1aRpViBJeTTtnbh2swKSWJ+VtVcgaiR+
	DlfMskGdh2dfiX03415ms+EGVN1EIFgvw77anOzpnqSceySVJUqCsWXg9An2MIs/P+OwIRMit3L
	hNW2XOyleljYckkraR9rvK0RjYJedBg434vgIihwrXuRRkT+m0bSDcPJvyMd/X1HiA5j6HKCRO9
	pIALd6VZxBCqOwHUK4PR0N+jvZyp1/tXOTSaSexv3IbFIFDRw7zf7ioRaas8TQZ5+2ouBfzE4rm
	3mzCaiOsz6QGIE799GAoqqNDPQyVqp6bERwU1bmLrNx7wW5QtRUtJ3cL2jSOzh8FrqL9R5Ytmg/
	o6QlBJPZNga8ZFQkcZ3S4dfHbodrevIKjlRLBSSBKyNBIhrLK2k=
X-Received: by 2002:a05:7301:2f86:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38a99f970e0mr7521437eec.3.1797828920747;
        Sun, 20 Dec 2026 20:55:20 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm20107016eec.23.2026.12.20.20.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:55:20 -0800 (PST)
Date: Mon, 21 Dec 2026 10:25:17 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Venkat Yadlapati <venkat.yadlapati@yahoo.com>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	linux-mediatek@lists.infradead.org,
	Hector Yuan <hector.yuan@mediatek.com>, linux-pm@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v2] dt-bindings: cpufreq: mediatek-hw: Add MT6983
Message-ID: <ayixNQ-I4h046gQ9@vireshk-B250M-D3H>
References: <20261213-aries-cpufreq-v2-1-f4e95be54491@yahoo.com>
 <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>

On 18-12-26, 09:43, Krzysztof Kozlowski wrote:
> 
> On Sun, 13 Dec 2026 22:20:37 +0530, Venkat Yadlapati wrote:
> > The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> > Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> > own register range in the CPUFREQ hardware.
> > 
> > Add a compatible for it, with the generic one as fallback, and allow it
> > three register ranges. The other SoCs keep at most two.
> > 
> > Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > ---
> > I used an LLM-based coding assistant to help write and split this
> > patch. I reviewed every change and tested it on the OnePlus Pad.
> > ---
> > Changes in v2:
> > - Add a mediatek,mt6983-cpufreq-hw compatible with the generic fallback,
> >   and allow the third performance domain for it only, instead of for all
> >   SoCs (Sashiko, Zhongqiu).
> > - Link to v1: https://patch.msgid.link/20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com
> > ---
> >  .../bindings/cpufreq/cpufreq-mediatek-hw.yaml      | 23 ++++++++++++++++++++--
> >  1 file changed, 21 insertions(+), 2 deletions(-)
> > [...]
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Applied. Thanks.
 

-- 
viresh
