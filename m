Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243312;
	b=cTcCUu8CBm53F/zectDgp3QqBEMKUNevz3frzItQPtaSkdFUGA89D9LFXrgIkU7IBQzg
	 ip8lNhPwYyp8p8m7x1HBkliRWrtBATkqTYP8OYf9p7FKx/1EaAoyH8U9dq47bonFg50om
	 EmqOakPQX6kWs6Dt95j5h1LZ59U2cqSiq1smUJIINjWXPvECpv4IPW4pMHoh/McWr2FTv
	 llIlYA7AmnXBtiyNjcJN+z3VgijZDqVjmRwyhj4/hHMvG6cWdZqdpSYCjBuWVHbww6BS6
	 M7E6JMyFg0QeUCDszdA5FOhaB4IG/8k3XUK1VpNwhVfoJDH58MBgiqh61s39IPD1oTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243312;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zSCHVpaJfEbbCcg/VRf5NhUoqon4jWBpJ5fJ0hYKyWo=;
	b=uPRe1w/fmFYJGHTaSE/WMY7p9d+6AdUWLbtCxGWL4ZplS+BxAXw1TCsV0ftEXTFxcWen
	 vAbgJXNffndCPaYmdYX4HbnqmCTN3n2Yi9NzAYsZwKjyxMLWnEQQCqEz0XheG0v1Xl31Y
	 g0GyzTTw5lkN+f18pBCcs0Y+zDL/+f4KOshYa6WlF5X/zHaN03XJCafoTGkC6bKU5AAsG
	 JUikkCMoLoA9g/GKsTHVMG5Ov+EAf99M1e+Aw30FbeiJzY8++EefwBY5U6S0PuQX7DXXV
	 1terGaanVAdxuF37HgwLNDB3IvZFAjveLca2rqLSmB1/QnTjuzK7vWlLTKn+7/G67wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=giLjJi+Z;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ED960A2611;
	Mon, 14 Dec 2026 10:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8ED960A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=giLjJi+Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797243309;
	bh=gjoHxZE1zFj0qozTfEF6zlEtUkvUzlKSYHmM9zKlEy4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=giLjJi+Zgzc0P9RzsHI9Rp80zKFLpx/xoxxGiS/Oauzypq+ocT3UQpWvoCLP4jqLA
	 VhqfO5tXSyBwYzyO4MJObvsRgNVtX9x89nLKaWmbG7FTIit+zFItHxYlNQkjcVBeZs
	 jtFrW0nEiSgCYqm5P8cCEuRebZYDD8i8RWEVHnmeJ741743EiDAzxhr2UsWVBcmtBr
	 bUcwcD5XW/by9qyGh1l7BGXzHyOOuAAH6z/ucOH7ObtOKXb/grB0irn3KcySVZYEDL
	 hI4R8YqyhLVjjQ5mHvnOoseAXuR7eRqgzaeqgWCzjbkpPg7XX1TplUS7s0tho1xH6d
	 E5seKEiXGD21w==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9128117E034E;
	Mon, 14 Dec 2026 11:15:09 +0100 (CET)
Message-ID: <75d5a82e-4661-4856-aa45-347d32fe5f48@collabora.com>
Date: Mon, 14 Dec 2026 11:15:08 +0100
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 5/5] mfd: Add support for MediaTek SPMI PMICs and
 MT6363/73
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Lee Jones <lee@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
References: <20260511101355.122478-6-angelogioacchino.delregno@collabora.com>
 <20261212190545.1225832-1-venkat.yadlapati@yahoo.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261212190545.1225832-1-venkat.yadlapati@yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 20:05, Venkat Yadlapati wrote:
> Hi Angelo,
> 
> I have been running this patch on the OnePlus Pad (MT6983, with an
> MT6363, an MT6373 and an MT6685 on the SPMI bus), currently on top of
> next-20261211. As you mentioned v13 is ready locally, here is what I
> needed on top of v12, besides what Sashiko already pointed out (the
> double indexing of irq_grp, the alloc loop, the unmask register/bit
> computation, the double free), in case some of it is still useful:
> 

I had to also do a partial rewrite of the interrupt handling code in the
MFD part - which works just fine on the MediaTek Genio Pro 5100 (MT8894)
board.

> 1. Since b05a50e2bd26 ("spmi: mtk-pmif: Convert RCS interrupt to
>     threaded nested handler"), now in next, the RCS interrupt the PMIC
>     gets is a nested thread one, so irq_set_chained_handler_and_data()
>     on it installs a flow handler that never runs, and no PMIC interrupt
>     is delivered at all. Requesting it with
>     devm_request_threaded_irq(dev, pmic->irq, NULL, thread_fn,
>     IRQF_ONESHOT, ...), with the PMIC interrupts set up with
>     handle_simple_irq and irq_set_nested_thread(), and dispatched with
>     handle_nested_irq(), works.
> 
>     With that, the RCS interrupt was stormed and then disabled by the
>     spurious interrupt detector: the PMIF driver no longer acknowledges
>     the RCS bank, as .irq_eoi() isn't called for nested interrupts. I
>     just sent a fix for that:
>     "spmi: mtk-pmif: Acknowledge RCS interrupts after their nested handler".
> 

That's not necessary if the device interrupts are correctly acknowledged,
though, that may be still good to have, just to avoid storming in "strange"
situations.

Has to be done properly though.

> 2. The irq_chip has IRQCHIP_SKIP_SET_WAKE, so enable_irq_wake() on a
>     PMIC interrupt (rtc-mt6397, mtk-pmic-keys) never reaches the RCS
>     interrupt, and neither the power key nor the RTC alarm can wake the
>     system up from s2idle. Forwarding .irq_set_wake to
>     irq_set_irq_wake(pmic->irq, on) fixes it.
> 

I already have this fixed in my v13 (which I haven't submitted yet), and anyway
that has to be IRQCHIP_MASK_ON_SUSPEND as you want only the wakeup interrupts
to wake...up the system.

> 3. RCS_IRQ_DONE has to be written even when the interrupt group status
>     read returns 0 (the "very unlikely" early return), otherwise the PMIC
>     never raises another RCS interrupt. Writing it once at probe, after
>     requesting the interrupt, also helps with one the bootloader left
>     pending.
> 

I haven't seen this behavior on my board... maybe that's different on MT6983?

> 4. On this device the bootloader leaves PMIC interrupts enabled that no
>     driver requests (the MT6363 PSC ones), which then fire forever.
>     Masking all the TOP_INT_CON registers and clearing the
>     TOP_INT_STATUS ones at probe, before requesting the interrupt, fixes
>     that.
> 

I don't remember (and didn't check) if this version does that already, but
the next one does mention exactly that, and does mask and ack all of the
interrupts at probe time.

The bootloader on the Genio Pro board also leaves the interrupts unmasked,
though a different set of, but still needs the same masking at probe like
your smartphone platform - besides, it's just good practice to do so for
any devices that can't be fully reset (for a reason or another).

> 5. The MT6685 (here at SID 9, for the RTC and the clock buffers) has a
>     single interrupt group, at
> 
> 	#define MT6685_REG_SCK_TOP_INT_CON0	0x528
> 	#define MT6685_REG_SCK_TOP_INT_STATUS0	0x534
> 
>     and no RCS_IRQ_DONE register, so I made that register a per variant
>     field, zero when the PMIC has none, and added an mt6685 variant.

Careful: are you really sure about that? ;-)

> 
>     Your PMIF cover letter mentions MT6685 clock drivers you are working
>     on: are you also planning an MT6685 variant for this driver, and its
>     compatible in the binding? I'd rather not duplicate that. I need it
>     for the RTC (rtc-mt6397 with an MT6685 variant) and the 26 MHz audio
>     clock buffer output, which I'd send on top once this is merged.
> 

I have a clock driver and a RTC driver for MT6685 here.

         GATE_SCKTOP(CLK_RTC_SEC_MCLK, "rtc_sec_mclk", "rtc_sec_32k", 0),
         GATE_SCKTOP(CLK_RTC_EOSC32, "rtc_eosc32", "clk26m", 2),
         GATE_SCKTOP(CLK_RTC_SEC_32K, "rtc_sec_32k", "clk26m", 3),
         GATE_SCKTOP(CLK_RTC_MCLK, "rtc_mclk", "rtc_32k", 4),
         GATE_SCKTOP(CLK_RTC_32K, "rtc_32k", "clk26m", 5),

This is the list of clocks that I have implemented in the driver that I
have locally, and I'm not entirely sure about what that audio clock that
you're talking about is - I didn't really look for it yet, so perhaps I
just didn't reach that point.

> Happy to test v13 on this device, and to send any of the above as
> patches on top of it instead if you prefer.
> 

It's always nice to have code tested on different SoCs, as that makes the
final solution surely a bit more robust than otherwise.

> I used an LLM-based coding assistant while debugging these on
> the device.
> 

That's really visible. You should recheck what you got generated from the
LLMs a bit more, and with a wider view - some of the patches aren't bad at
all I admit, but some others are just about hacking your way around to get
things to work.

Maintainability of code is essential, otherwise it will all just explode
one day.

Btw, it's always nice to see the community upstreaming those devices and also
finding "random" bugs around: keep it up!

Cheers,
Angelo
