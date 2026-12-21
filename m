Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866351;
	b=Hwnk0w322eniNv/bmzSmbV3/x/jvFoOgmXCkZtTVYjlHlP/BOe566cCA4Nv8njJidORr
	 UqFigdRw5LdFlTmYTuvgVOdez3Eo+OSB4pmaaQl8uGkw4zbMhhl7nQEojjEGuy8vOpgV7
	 uEksbOR4omRl+qQjU8fk68yRHCapJrlWxU4Rxl/8bMFA439NZIMlDFNVEX3rOwtaUFCMk
	 BayIHmdpgnAZHVhx+esndohnOJNdW0OMXV1D/krcck00mfqxiWXSzTGJutPWpJyOnqmkK
	 9Y11NPlKjZDKPtjPUynpBlS3hQV8ELq7ZTjUgZoasim+2ygXQLfjebbyqDJ3vmunhig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866351;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=f/+1vecAZuBtVVyNIx8+0/F10/hhdCZT32frTD0ypsM=;
	b=5icjJDbmkV4xeMJQPYqgUc4+fQfucE0269zWY2jucRE5AciFAsfeRdwXgbaBk8u8SojG
	 Rs1Bb3+CF39auSBsU9joRmq05//scqnF6moto5r7UY1rbJhxRjs1lf2mQFTGEmCBY5Pn2
	 yXwJG+qpmkhNdc7d2+HotX1NG94ORscYjU160+hYgy3PAgnOl4zjwpbH1wsscp4ueRSlQ
	 r6eDpV7xLHLQF6fUBAO5TksmT9KKZEYrRMFaGW71soBQfhUsNL25tvLoJ5X+uk0M+AMVZ
	 kzCx8QW77oS65yjQGP1gBfMfKr1zYlKoTIWt7OCsb7+jn687f8BeUmjmN0/PQ/xNJWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kI9mhHv2;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8929B606A31A;
	Mon, 21 Dec 2026 15:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8929B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kI9mhHv2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797866350; x=1829402350;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=f/+1vecAZuBtVVyNIx8+0/F10/hhdCZT32frTD0ypsM=;
  b=kI9mhHv21VxcsFNbq7546y555ISWcAUDftqUvv6i5Xm+WneyOrQ4Dplq
   i3f6pMdWFllW2Sbe7EOgaxe+wFmYvBZopPTnF8Clz1Bwid2oJtlN2b368
   RFWT6rvCWXbcqjlu4ti4hd2jacHQ8RJTkQXPm5wI/LScyxY9WV8ozAe5z
   rqXE4xAQsV39mOtpO8qAa3g8jh3ZAbzn8i1jlvrHwFPXCzkNCYMRM4HGi
   JcP73qmNg5QIuVsQQcWq2ly3VgH/S6J4PFeq60T/lmZJxZebG220Jaifo
   SCrPnqjGLbHXltr31uN1eXNKZZu77FBrFoBSZwVFhK4S/cYAt9B1rJ+ev
   w==;
X-CSE-ConnectionGUID: VgS0bYLmTaSLilBSD6V9ZA==
X-CSE-MsgGUID: u28dnRNNR/euZintWIqNnA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6920960"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6920960"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 07:19:10 -0800
X-CSE-ConnectionGUID: lZNKB6cYTryzyCGCYWWmKQ==
X-CSE-MsgGUID: iMWYAC1ATF+D41mLsukIeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18841140"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa005.fm.intel.com with ESMTP; 21 Dec 2026 07:19:05 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id AAEA099; Mon, 21 Dec 2026 16:19:04 +0100 (CET)
Date: Mon, 21 Dec 2026 16:19:04 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Andrey Derkach <gabin278@gmail.com>
Cc: David Heidelberg <david@ixit.cz>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH 1/3] usb: typec: qcom: gen1: Report a partner attached
 before toggling
Message-ID: <aylDaN-fT7JreoI8@black.igk.intel.com>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
 <20261221093520.3310571-1-gabin278@gmail.com>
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
In-Reply-To: <20261221093520.3310571-1-gabin278@gmail.com>

On Mon, Dec 21, 2026 at 11:35:18AM +0200, Andrey Derkach wrote:
> gen1_typec_start_toggling() disables the Type-C block and enables it
> again, but a PM660 that sees a partner across that keeps CC_ATTACHED and
> raises no interrupt. If TCPM already saw that CC while it was not
> toggling, it then waits in TOGGLING for an event that never comes: no
> partner and no PD contract until the cable is replugged.
> 
> This happens when the port is registered with a cable plugged in and
> the CC comes back during the port reset, for example because the
> charger driver, which probes right after the port, rewrites the power
> role command bits. On a Mi 9 SE it happened on both reloads of the
> driver with a USB cable attached.
> 
> Read TYPEC_STATUS_4 after enabling the block and call tcpm_cc_change()
> when a partner is already attached.
> 
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>
> ---
> The change from my 19 Dec reply to 06/12, as a patch.

What are you referring to here? You should give a link to the patch in
lore.kernel.org.

>  .../typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c   | 15 +++++++++++++++

This look like the kind of crap that some of the LLMs generate. I sure
hope you have actually compiled and tested this. This patch does not
apply to any tree.

Please start again. Use git tools to format and send your patches.
Don't forget to include a proper changelog. I would also like to see a
cover-letter since this series has multiple patches in the series.

Thanks,

-- 
heikki
