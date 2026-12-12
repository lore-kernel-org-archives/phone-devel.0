Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.244.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102354;
	b=HVk35KSR7/hEwolCvuhtHkrgPEGBEwxv6gjV4xvKeFKq6kWkNIaCxdsLENX+sEij2/B9
	 sg9GiMy4IwtAjfg6s53X3nmcce2i/d5vCaekSk3xjASfjnyosKJMls1qCXiwv27harMP8
	 6lNzv+ozHhdimz/2S7jYobCINpMAFX4wxfL3/6XONilQtTqG9RhoVDOHh6wCNA1rvtdff
	 LVhjVsBpfucactmkXmVBcIW4cgLe6HNxTKtMXfaMikj25U8SvNJcZGAy9FLCM5V1LvMJM
	 EMM4zgieOk2gctnsFog9MfTVMzNcQ6J6tX4HikGkvCZkzRjxjhmZ33P/osBsi82fHxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102354;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=93UvS1IU2mU8/MW0I2hXDoNBe2+rdVkysdOEWXMd7og=;
	b=U8x92HKrrYoulBWI0s8/yhzMeLya92MnzLQQNCeaUdPC25o5auHM149CXE4TLR+9y/ir
	 meRWJtK1IRHzEJjtFNXmvwOgDlIYTIWUY0jDk27DtpvLpSrXO/3oyk5NAImfy236I3n0A
	 3xX2TbeKIhhFo+a9HLjUr4XtNNtCdb4EHGs4IiRnbj/ijHZxqAB4o/gaht5eyqANd6xXs
	 U7XSeuAF365glfQVxP/+3Sxi16TAKh6Zr3n1TaTYYWlFW2AyRbAx4Hb+caRMQKsnllNor
	 drNV4VQU8ysFLb/BwI0nhq+TlxeYv+EsR4R6AHnpFpa9aWXh0SN7OA4uYgo1PQIyXpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=FgNUM4Hc;
	arc=none smtp.remote-ip=106.10.244.83
Received: from sonic309-20.consmr.mail.sg3.yahoo.com (sonic309-20.consmr.mail.sg3.yahoo.com [106.10.244.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265F8606A31A
	for <phone-devel@vger.kernel.org>; Sat, 12 Dec 2026 19:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=FgNUM4Hc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797102352; bh=93UvS1IU2mU8/MW0I2hXDoNBe2+rdVkysdOEWXMd7og=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=FgNUM4Hcy+CAYdc9GzX2Msp5HKMIFHbXpeZZ18xbILq27k22+viN94VBm42vcI79twY4c5RINxV
 6PyuxOqiBstxo9VE8wdHQp+ZTfYikcNu1rs40IcQS7F4o7NNxmuNxx9YspID0GM8FvZfLLTD9/nOT
 sjw6Trj4uPeBpvkNPKwm5vFGPWpTWOIgZ9CgOmu08k5V9niLSwA4nXqpnvBb12XJHIpk9KR0YY0cN
 iX4mf3QW+vYESTwtn5fUqOgkMdYA0u1koBsEa52VDXhwSJa9/YrrBp59lpupaApiPB5fIvgEpuFS0
 5FoG52yt80KMuuSj4fzuaMnsfUOk2mwdnuWg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797102352; bh=iQRdXekzr1hH7wcf19EnHj+IgE0MMyWZrMS6NaYFF+3=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=rREHACCAaQHJgCje9yjVgaQc0Vt
 bqw4rsCpPGFZ/2V2RW97C93lezOkX7MJzW/yTUrSoUmxFjUpXSwBlFZK/EKFXU8ksdMOYzjyckFk7
 LnQSKcCp9RMkzR1MecFJNvvnqb0ODqTaBuwEdAzkmWlUZqoypRgnM3VtGESnAG0Og5uI29pVL6sX/
 OslodYOVpbN4ZIU4k4oWjQOs4NZQIxAkjiVDEsjw3gqi9i7m11VHQQxae6pakRfdPMWJBUGlOXiiv
 /hqcaKmq8IZyQ0rMnmKlLTf4UNB0jyahkIQ/rtHdvcCmS6WRyw6QqUxF7q+2GQ4h8c1dIsJ2b8IKM
 vH+xQEQ==
X-YMail-OSG: xI8pV94VM1nYTMmXLt.8G356CmrvoOKf0ybY17v7FKbYKVAbb2Go9RPFMjcNJ5N
 .mG56qpFVLWLkjcJC6B.pmjtpxciJxBTvCIjf7Ct9nxLL.DwnIXwEq4dekD7huQOnNlh2txQOle5
 ky6WZfiIj9yJLLFKKL7oBggIDNsFA67OB5PC86e2Flrrxl8zjtTWDYC0cvVeh2rNZFLghl1_7lx9
 5MyNYooTw9Qrc.VWTOp6JORq10Qwv7lxxSgY69E3oM8WlqJbfKdSXv50O5EDJB57xN2_aroP.Lzh
 0XGjkUAhhuO3rfkt1QezIIIK0vt9UZFxvthwKvvYwzEXjF96d79.NB0FemaOQdNjOIIdwRLKf797
 H8HzGTUcVsA6EZO0jBQbmK.Supobnrj9xrZ4cJiAb5hZi.WrEmPcC8q.ArPnkAHynQ4v3O4LKHOw
 8zopAgMasdO5uqo4SqKGzVY.KRyoJbwyIupCQa1eoLtuguHVpc6_zv8zzQltFySbAPg7W4octcVd
 sJdHLJC3KO7CH8kmyfcnyuNEx48X5tlZlm7ObgglyxWz.e_QSjKnNxbBb.S9vYtBFhp7r471MfLa
 COO522FE2UeO4XUQAPZ4UpCZnr5dDJKSvQVtFvGJOcC3_eoe_9C35JfnV25O4GjL8UeE2L08yxIA
 PE30210FkeYoYCzr0sRglPdaN27vZLTLZbCmKaidU_N45hnOEfHdG8jEIPQmxZ0KiA5wmey34XSy
 cURFrejCozvN4YA7urJ9ZX4D3o5MDrFvGZzMtKgiN8lNDlguI.7V9hWNt95_Em42CPzttfNp0y30
 NHrD3DUhJfvNLStGNyAp3vHFzl7dHnGvn0UQxXlahF.vW_gD9spFkCk28T8s9zNdnnNjDCh_XiIM
 oqA7Yzb6tvpUQRjP4kDO2QeoVS4OYQHNK1E7dLy7VGGKsK.YgZ.tqo81mJS7JvsnFBmBBVArLnep
 K1vk5tOePGvMgcTK2KwkWqbQ19jL7E0q9H6TGG4asmmcyA2TF6oTxG_gcqzpCEqPoJ0Vm8Tjj.Tn
 CBq65cIMWCBBwcih.CFkgj9w5Qcmfdv29gsgFo1uUEnZlf.LevjjeyizRKxlhj83zQ68XGOua8n2
 Y0PKN9MZHgYFMqrBjUcPtkTrUjgD7z_wMRMgtQkFhsrfPmYRNjsaGhdIE20fXB0r7wYsM5QDTmGT
 lF4wjeQeOIQYEX6tFSDr3UWWDZePQid71K22uRgRuj.mNElLpOMsKqrYLO3AhggEGRdjUfurg_8U
 6jtiuM0u_GZwBCW1AwWgkVIz3wwXX9Zg3Jk5AMc307amyVYZlou8jNnlhsj9M.PhYCXlf0fFZLyY
 pW5wPQLd8i.Ijl9XA_s9DVFIR3v8aZjBYDmt0m5rbZ5Rqt1A.umqhYrchFrSFAe2DHB_JKC1KEK0
 1sd0aE8aLRizgKVzLn1Oeu8p_w0d1bgtzcEeP6mqeZmWzAh9hR0PvopEW122Jn1D7LJCEMQNLBAM
 IZSv3eiU40j7W8zS3l17b4ZlEXjnNUgb4Du4QziVgeqDqExc73XCrkfd4KqyC9OaE8SSNjqpTMkZ
 i16ok7qbVx59h62Nu6SiWhtxGkA7o3JC.V1xLYU508ts3JuNt1WuGoPhkRLk3pTl0at9gb7Ac7.K
 zDtflzPbx9MD7qftoBjc5aJux7hR9qBA6U8nvolTNxv3s01o0p_aDZC7U5uZGMb4XcTUEfk2E37u
 DnOEcTBqzEDtYPvcyfjLxx4hCp5pXIXoaB7b8EzsV2BDP2fZDAJnzxArJ5FNPx2UCL1AcmvaNvAB
 97Aej0OnmCCUidrN4P4VubHuNfK47jyUTL_7Y3pWCObTZZtzbONlCZoDAXkpGZDLjHUL96abBYfP
 XcHf4FsEwcSaDkoaWJ0j1DKWhA7JU9PU4VUQg.0O7QLOUzqjZ7PkXFNQAMXXZ1IvWMK_ldBW2lFF
 zutfrNCo5Divg4xkybxPh4H32D5eQuG2StZVTCUkfAEex_5vRLnMpjDJ1kEstN1xNuvsx4McY03O
 W7KW3hd09cviHXLRni4VWiJJnneQTWNeB6MoIURU1d2shPw1MmJ5MrA6lmhmF675_ciKn0SPAxov
 FQ9ToGC9_jj2NbW2gcuIXhvG5B3rNGmwqIUz9FFBwBs_O7yXmu3gZA6r5B4ZMP4ufnAauS7YwdWV
 0GfV28HoEiWafTdrCMHpgeeYcPR8i7yqvMOMtGWpOH4CFnGHX3F.r6OLbYU7AqBZ_zviEtZhLjtd
 5zyh_D4hA17ocToylryNehYTyUzrDQ.ep20FCVqg-
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 62845ace-e8ba-42ec-afc9-42a782642700
Received: from sonic.gate.mail.ne1.yahoo.com by sonic309.consmr.mail.sg3.yahoo.com with HTTP; Sat, 12 Dec 2026 19:05:52 +0000
Received: by hermes--production-sg3-5ff9d6888d-cf5wf (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 98d64f74fdd96e1e4db6e6addb7c1b6a;
          Sat, 12 Dec 2026 19:05:50 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Lee Jones <lee@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v12 5/5] mfd: Add support for MediaTek SPMI PMICs and MT6363/73
Date: Sun, 13 Dec 2026 00:35:30 +0530
Message-ID: <20261212190545.1225832-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260511101355.122478-6-angelogioacchino.delregno@collabora.com>
References: <20260511101355.122478-6-angelogioacchino.delregno@collabora.com>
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

Hi Angelo,

I have been running this patch on the OnePlus Pad (MT6983, with an
MT6363, an MT6373 and an MT6685 on the SPMI bus), currently on top of
next-20261211. As you mentioned v13 is ready locally, here is what I
needed on top of v12, besides what Sashiko already pointed out (the
double indexing of irq_grp, the alloc loop, the unmask register/bit
computation, the double free), in case some of it is still useful:

1. Since b05a50e2bd26 ("spmi: mtk-pmif: Convert RCS interrupt to
   threaded nested handler"), now in next, the RCS interrupt the PMIC
   gets is a nested thread one, so irq_set_chained_handler_and_data()
   on it installs a flow handler that never runs, and no PMIC interrupt
   is delivered at all. Requesting it with
   devm_request_threaded_irq(dev, pmic->irq, NULL, thread_fn,
   IRQF_ONESHOT, ...), with the PMIC interrupts set up with
   handle_simple_irq and irq_set_nested_thread(), and dispatched with
   handle_nested_irq(), works.

   With that, the RCS interrupt was stormed and then disabled by the
   spurious interrupt detector: the PMIF driver no longer acknowledges
   the RCS bank, as .irq_eoi() isn't called for nested interrupts. I
   just sent a fix for that:
   "spmi: mtk-pmif: Acknowledge RCS interrupts after their nested handler".

2. The irq_chip has IRQCHIP_SKIP_SET_WAKE, so enable_irq_wake() on a
   PMIC interrupt (rtc-mt6397, mtk-pmic-keys) never reaches the RCS
   interrupt, and neither the power key nor the RTC alarm can wake the
   system up from s2idle. Forwarding .irq_set_wake to
   irq_set_irq_wake(pmic->irq, on) fixes it.

3. RCS_IRQ_DONE has to be written even when the interrupt group status
   read returns 0 (the "very unlikely" early return), otherwise the PMIC
   never raises another RCS interrupt. Writing it once at probe, after
   requesting the interrupt, also helps with one the bootloader left
   pending.

4. On this device the bootloader leaves PMIC interrupts enabled that no
   driver requests (the MT6363 PSC ones), which then fire forever.
   Masking all the TOP_INT_CON registers and clearing the
   TOP_INT_STATUS ones at probe, before requesting the interrupt, fixes
   that.

5. The MT6685 (here at SID 9, for the RTC and the clock buffers) has a
   single interrupt group, at

	#define MT6685_REG_SCK_TOP_INT_CON0	0x528
	#define MT6685_REG_SCK_TOP_INT_STATUS0	0x534

   and no RCS_IRQ_DONE register, so I made that register a per variant
   field, zero when the PMIC has none, and added an mt6685 variant.

   Your PMIF cover letter mentions MT6685 clock drivers you are working
   on: are you also planning an MT6685 variant for this driver, and its
   compatible in the binding? I'd rather not duplicate that. I need it
   for the RTC (rtc-mt6397 with an MT6685 variant) and the 26 MHz audio
   clock buffer output, which I'd send on top once this is merged.

Happy to test v13 on this device, and to send any of the above as
patches on top of it instead if you prefer.

I used an LLM-based coding assistant while debugging these on
the device.

Thanks,
Venkat
