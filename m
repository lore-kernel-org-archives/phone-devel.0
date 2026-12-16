Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450449;
	b=kcCECsG93fW6JldXR80vbXPGi6UY/pS/Z+PJ9/Eq17Yr4pTQu6MgVG4Ypvvlbpbnn+jo
	 LD9uyMPJPK4QQWQCckC8rfrN042tEzVQbEvukwq9K1a5vl0QDxmi3czi3zf5hMniw5a2t
	 yKgc/bhKNNhxz+VuhCR2Da1XV5SrMGWSKQoksBpWUiFE+e+hbYui9o8wnlX/g17ekEmX/
	 EsxIddWdz708Le5FGKT3ECOw5HGIQ9yH4fKH4SNyzEPuQmuaxnTyWfgixzUkuXmLS1s+A
	 uf6K+nCZkgVXk0bqWEGUEYmpylMKL1hinkK7bwLEbuh+SNH55v8sECDPUQU+T7701kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450449;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3hddL/YSqrnpCbi3JPPMQI+7DE2ekvGD+0LZnegZqp4=;
	b=ojv2Js6JeN8G2emunVgKkhmPbpzU0uduf5xgD/L2HCmA7c86E9ykvqEHNaqCdxlATBIO
	 HjGuLTZug1DqFRK74b+JuYG5+BQkY3xQz89hvPQJNUEC/peVJl/ChBjdymeBvIVdRQ/O2
	 eng/7y/0MAX4A4jO+uphjl2LizkRsnU1+zGIvnP83qgYAAanEZetrVNFCBhfwVrjheElE
	 4RIa/7nsRYx1IqrtdeGJ8cN7DJbKGyRu2cB7Nx+jpZLJqgZn5xEf66XoR9TVGFd84MHZN
	 TxUkrX+8zw9S4GHHs+EOBF5PBfCCRhiZYWmbbweZW179ybWaVpDasSnFvzX5AAu/MVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="bk3+6i3/";
	arc=none smtp.remote-ip=79.135.106.30
Received: from mail-10630.protonmail.ch (mail-10630.protonmail.ch [79.135.106.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3EA606A324
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 19:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3EA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bk3+6i3/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797450436; x=1797709636;
	bh=3hddL/YSqrnpCbi3JPPMQI+7DE2ekvGD+0LZnegZqp4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=bk3+6i3/nBe7LT+qAPyP4N0v4atMOuTRMsriZ329DHjkBnuncFmjmw/6ji0/YzfN5
	 Z15CXB/2tHKmG+oUU1KlkNio+CCpdpUmdSeFmruOybhSl2VYQ/14/yUsxoqgEdQ96j
	 939s6i6jqef1ra3OlIO4TTOsGceB83a3RPuOVZ9LQOMgwiBy911nyhGBcdizT6dol/
	 jYW/HfClewHqnG+PwAQSNP1KlkAMTuie0wI3C9aP5PA04qgV5CpoiwMTabRk1L423T
	 tbMfKgbUOP1tsA38odWhFAQoJcMNgMFz/S8hZlDLzLAEpMJXIpLc5QZDuewAgD3do1
	 7qkCIGKhYyGlg==
Date: Wed, 16 Dec 2026 19:47:06 +0000
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, angelogioacchino.delregno@collabora.com, sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, matthias.bgg@gmail.com, p.zabel@pengutronix.de, ehristev@kernel.org, chun-jie.chen@mediatek.com, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: mediatek: Add MT6983 basic clock support
Message-ID: <tXhSn7llKV2eNi4VbDRhWusJs2wZ4fa6Q-aADtfxhf1FO3RL4iRJcjXXFpDPcIrVZT9zux2cy4ZmheYm5NZ0VoJ7F-mx63EgYTtjY_JsSOk=@protonmail.com>
In-Reply-To: <20261216193252.855398-1-venkat.yadlapati@yahoo.com>
References: <r1C4oAZOdlJxURoBFgYTWowxqaLFbq73QyXk3-KYmrvg2g2cENK74vV3LWbEQymtPW3s26YpaikfAhFtFpVdYR5OmHK0yf0oB9T-Fdr6mdM=@protonmail.com> <20261216193252.855398-1-venkat.yadlapati@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 869797b7034f6abe74cb88619687f9ad0e459bcd
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Wednesday, December 16th, 2026 at 9:33 PM, Venkat Yadlapati <venkat.yadl=
apati@yahoo.com> wrote:

> Hi Roman,
>=20
> On Tuesday, December 15th, 2026, Roman Vivchar wrote:
> > Hi,
>=20
> Thanks a lot for the detailed review. v2 is out, rebased on clk-next
> and with you on Cc:
> https://lore.kernel.org/r/20261217-aries-clk-v2-0-139ceab08d3f@yahoo.com
>=20
> >> +=09PLL(CLK_APMIXED_MMPLL, "mmpll", MMPLL_CON0, MMPLL_CON3, 0xff000000=
,
> >> +=09    HAVE_RST_BAR | PLL_AO, BIT(23), 22, MMPLL_CON1, 24, 0, 0, 0,
> >> +=09    MMPLL_CON1, 0),
> >
> > Why this PLL is marked with PLL_AO?
>=20
> The MediaTek kernel votes for mmpll, univpll and imgpll through a
> hardware voter. I had used PLL_AO in place of that. In v2:
>=20
>  - imgpll loses PLL_AO. Only muxes that Linux enables itself use it.
>  - mmpll and univpll keep it, with a comment. mem_sub_sel is controlled
>    by firmware and never enabled by Linux, and it can select either PLL,
>    so nothing else would keep them running.
>=20
> >> +=09PLL(CLK_APMIXED_MPLL, "mpll", MPLL_CON0, MPLL_CON3, 0, PLL_AO, 0, =
22,
> >> +=09    MPLL_CON1, 24, 0, 0, 0, MPLL_CON1, 0),
> >> +=09PLL(CLK_APMIXED_IMGPLL, "imgpll", IMGPLL_CON0, IMGPLL_CON3, 0, PLL=
_AO
> >
> > Same.
>=20
> No topckgen mux uses mpll, so Linux has nothing to manage there. v2
> doesn't register it.
>=20
> > This SoC has no apmixed gates?
>=20
> Not that I can find. The MediaTek kernel for MT6983 registers only PLLs
> in apmixedsys, while MT8188 and MT8195 have the SSUSB 26 MHz enable
> there.

There might be some random writel in the downstream... but given the
complexity of newer SoCs... this is probably controlled by the bootloader
or coprocessor.

> > I don't think this needs comment in the driver. You can put Link: tag i=
n
> > the commit message for vendor driver reference.
>=20
> Done in v2.
>=20
> > Split to dt-bindings/{clock,reset}/mediatek,mt6983-infracfg-ao.h
>=20
> Done in v2: one clock header per block, plus reset headers for
> infracfg_ao and for the two ufscfg blocks.
>=20
> > Remove _ck suffix in both bindings and name. The _ck in their downstrea=
m
> > simply means 'clock'. Same for _rg.
>=20
> Done in v2. This gives apll12_divN and tl_p1_sel. The fmem gate is gone
> entirely, see below.
>=20
> >> +=09/* I2C bus clock, not part of the I2C binding */
> >
> > Should the binding allow this clock instead?
>=20
> perao_iic and perao_ssusb_pclk are bus clocks of the whole I2C wrapper
> and of the SSUSB APB interface, not of a single controller. As on MT8196,
> v2 doesn't register them, so they stay as the bootloader left them, and
> nothing is marked critical.
>=20
> > Is clk26m a correct parent? If it's 250M, then it should be some PLL
> > divider.
>=20
> The MediaTek kernel says clk26m too, which can't be right for a 250 MHz
> clock. It most likely comes from the PCIe PHY. Nothing uses PCIe on this
> SoC yet, so v2 drops the PCIe gates. They can come back with PCIe support
> and a correct parent.
>=20
> > Is the ulposc clock defined anywhere?
>=20
> Only as a fixed-clock in the board DT, which isn't part of this series.
> v2 registers the 260 MHz oscillator in topckgen, as MT8188 does.
>=20
> > These look identical. Consider having single disp_parents and then usin=
g
> > it for disp and disp1 muxes. Same applies to other parents.
>=20
> Done in v2, for all identical arrays in topckgen and vlpckgen.
>=20
> > Don't abuse CLK_IS_CRITICAL for this. You can tell users to use
> > clk_ignore_unused until the DT is mature, or model it as power domain,
> > since mediatek driver allows to bind clocks for these.
>=20
> The MM_INFRA power domain already takes mminfra_sel in the DT, so v2
> just drops the flag.
>=20
> v2 has no CLK_IS_CRITICAL at all:
>=20
>  - As on MT8196, the bus muxes and the muxes of firmware-run blocks are
>    registered without their gate.
>  - The infracfg_ao gates used only by the secure world and the memory
>    subsystem aren't registered.
>=20
> I also booted without clk_ignore_unused, which I hadn't done before. Thre=
e
> more muxes must stay on, so v2 registers them without their gate too:
>=20
>  - mcu_acp_sel: turning it off hangs the SoC at once.
>  - peri_hf_fmem_sel: turning it off hangs the SoC at once.
>  - ap2conn_host_sel: turning it off makes the connectivity power domain's
>    bus protection time out.
>=20
> >> +=09/* DVFS resource controller, not handled by Linux */
> >
> > Is it? There's dvfsrc driver, unless you mean some coprocessor (SSPM or=
 SPM
> > )
> > controls it.
>=20
> You're right, the comment is wrong: mtk-dvfsrc exists, and its binding
> takes this clock. It doesn't support MT6983 yet, though, so nothing would
> enable dvfsrc_sel. Until it does, v2 registers dvfsrc_sel without its
> gate, as MT8196 does. Once MT6983 support lands in mtk-dvfsrc, it can
> become a normal gate that the dvfsrc node consumes.

I think it would be painful update clock drivers with each peripheral.
I can't tell if it works, but you can say that DT needs clk_ignore_unused
in the commit message or add bootargs property in the DT with this kernel
option. Perhaps someone else has better idea.

Best regards,
Roman

> >> +=09/* system timer (arch timer) */
> >
> > Are you sure about '(arch timer)' part? I think it's downstream comment=
,
> > but systimer doesn't feed arch timer on older SoCs.
>=20
> No. It came from a downstream comment, and v2 removes it.
>=20
> Best regards,
> Venkat
>
