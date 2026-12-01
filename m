Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155818;
	b=Vv1L+QcAXruyP+0QjhqxBe+TcjGXoYM5fuihdOwok0apATdZK46NY0fUw3b0+CTz6VAm
	 ekHzBwLGI6Zg8ccds070hm9sp7IzVuI0I3Ydk0bTzVHl7zcGXLdf3dxnV4nqo3D/G4rvl
	 iRgzj6Yt54I08s7q1WR+q+/X86uZV8BF0NH+GO5KRNM7k6DcNdYCvWTCgAHMEaAJ4bfuA
	 vLv9oi870eDC+xN223OAK5K3I5tfW7QteWm+xuqWgDMoOnB8JAna2uL7Ji9JOMeTucTas
	 a3kYmVNclCiM7he2fdfh7QSHSYa3LDz2HG58SyXKn3XakTsnexaPx3du+p0K/G2EyzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=E8rQ+f8C/ltv8IzA3mljUPZmgP+jOXNolU/e5zsyuz8=;
	b=lwyBqtEJLyTulB2WrS8qkjgVr9ZOFssSlWpoLzf4h2MG8xAoDJkaojsu5PVC5I6tOyOq
	 fTMjvom23nVLtDOfSGofh1VPo2SfBqKlGykCRzXEV4C1E9y7tR2fGJQQoGK8pGGgCiPcv
	 nR/wnitZIdmW/+nckZkofmWsu0pCM4uoYiNFETH8j19q58M78a4lohEfCdE7v+bEkjj/Z
	 xQXeZAk7t4U8I42yIMLqXrIymNs+LBpmcpnsfudXLzxFvDRiI/pT1MKrwEVWfWIJ6MECo
	 SNhNVoaQL/GmjS1LfY1PFW/fE0AXceqvc1mwg/di1bwnr474ruQdcDJQWWcJQ7PDBiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWprzGWB;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8B1606A325
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 20:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD8B1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWprzGWB
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c516a574bffso986580766b.3
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 12:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155816; x=1796760616; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E8rQ+f8C/ltv8IzA3mljUPZmgP+jOXNolU/e5zsyuz8=;
        b=aWprzGWB61dc7QBhcOa/GrjPifgEpGHEaeKOrNPfiIzDNWDU9yK21CLsWxToZJ8MpA
         u7qnB2DrX8P+gH547PBwLnaPuDIm0o/5tHOC4/Cgn7H1+psnoLnv7ip8dMBjv+SWvJDx
         o/20Ees2bGdoDXMrPaCoR2120wpEcDvdCrnUdOK2zAp0GHtXvALkDSllch3jHhTRveAn
         yCAt5JACkO65VtJkc3Z3ZTu+ruN92ggXag8/XxLY71RbGQM0Ilx4/R4F3DGHCK/jkVed
         G8HkPqCpCyMQ2dY/zurjmPPuhDgVA2wzNkzXZ5EZf4Hb/I5a0sqASpzKGlYWSBwjE4lK
         PS2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155816; x=1796760616;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E8rQ+f8C/ltv8IzA3mljUPZmgP+jOXNolU/e5zsyuz8=;
        b=KecNd94MDEZ9Xx0Pc7n/FDoRdxLxACmAVWD84gobWTsovy5COgillsQCApbb6Nn9Qr
         bUCX9SC5QRPKrA8W5zr6r5TS53gHqsmL6n/X/4x8qZnTYDw1g4kR+JTniUS5EothUDtm
         pQjLMOf7B9jshHGLiwUF9LYHW3L4cH+DnwBJerMISQR3VCRqWIehCkE8D7KbwTETQ4KW
         PSjw7icXvFqF3kXhoEsSR3X/3XEbeMXRWGVllRX/rBem1I9XMDOCxqfRaMlzge+VguFi
         kk+1defe8EVQ9XVgLEFezJdMU41GDjyVoDz20wnOgOz9Pi+3Zqtp2Maparrmx9EWrsb/
         2olQ==
X-Forwarded-Encrypted: i=1; AL+hErEOKbJ3kkYXfKZgxjqYuBdY4JJR4fJ4BhFb8Hpu0Hb07tUOElz54CBy2YBdREN8TYG724q7Pk2nqsSFvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9PguN9AWoV4Lw34GctuyLbgGbx5Yf5/hfiLcMJ7KkfZOyf4LlL
	tG40vruMLwbLGhGXhO85lDZQWnadHnl35HHvL+CawpflmZMEUGrZkhKt
X-Gm-Gg: AZFdTZeSmN1PiQV6EAXld0n6QOnzM3bBPOo/qvGKRAmCQpdqGDv6V2wHlG6lWKtnaW8
	Sg8qwqfsnsl3tvcAccs36WTYzpyZ/COjDyrrvigz7MlFjaFGNa+AbvIsEkedWoY6erYxSdFcBgm
	pV0kL1LjuNZ1608y5fZb4MYpsN0tzm/ddPC0+3W2MvDQHKSswWMfVCpsl63r4EzaWQSe81S5JGu
	/USZaqtJnruC3iEsrkR07IN1QXPtQLD77Q/JnL4dPbfgnsEuClpId30GK84nlJ7ftwF1dyd7f1b
	x/+qrj9PwrCEiIBcfSBRd8mbviTceKScrRomQ5RWCah/HL+AbzNSEAa8U6dBv90n0dQ2wihw+UE
	JEcHXOquTIpgP2s1BWcclmJ9xIeEgIMpPbzgdxmCREHt1bADGjmb4amSczvTPxJa1fGRVzlp+ys
	ExlhKBvBOizA+JEqoLJnJbIFhOiZ+j8rvUxY+oXJwQVovk7a2R9sUeQQPpiUlsilbLMHIru91Lp
	NHshkZJPgiAbwZz5SgPTnyrQzD4T+CvcaonCSgo3tD+LK92FuXWn4g/AmRLR2CB1YkMjl7vVo6l
	JQln4Hwq3tOwMpwaDj8iRpunuRiPwabMi8q+u0d1PoeaOQFi/8OTD7Suune8C6cR
X-Received: by 2002:a17:906:c1d3:b0:c2a:34fe:ea4d with SMTP id a640c23a62f3a-c513aafb433mr2300225866b.25.1796155815971;
        Tue, 01 Dec 2026 12:10:15 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:14 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Subject: [PATCH v4 0/6] arm64: mediatek: Add initial MT6895 and Xiaomi Poco
 X4 GT support
Date: Tue, 01 Dec 2026 23:10:03 +0300
Message-Id: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WQSW7DMAxFr2JoXRkSNdjKqvcouqBlKlHhobUUo
 0WQu1eOuzCa5Qf5HocbS7RESuxU3dhCa0xxnkrQLxXzF5zOxGNfMgMBVkopeJxijjjwMdvWGS4
 tBdlJpGAMK9DnQiF+P4Rv73tO1+6DfN4sW8clpjwvP4+Jq9z6/uTCgBQWoDagGt1wyTHh0FM9k
 Hw9jxiH2s8j26wrHDip/i+1AhdcYycQXUDlnnB1wOEZVwV3xmtrXENW9Uf8vh+10Ne1PCvvl7I
 OE/FSH2M+Vb1UrXGWXGgBhFLaiQ7INA15ILQ6ACJo64vs/gtTZ323gQEAAA==
X-Change-ID: 20261110-initial-mt6895-16ef1b1aef55
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

This series adds initial support for the MediaTek MT6895 (Dimensity
8000/8100) SoC and the Xiaomi xaga board, sold as Xiaomi Poco X4 GT, Redmi
Note 11T Pro/Pro+ and Redmi K50i. It is enough to boot to an initramfs
with a serial console, CPU idle, the CPU and DSU PMUs and the volume down
key.

Bootloader dependency
---------------------
This was tested with a modified LK bootloader that is not public.
The stock LK cannot boot this DT, as its Android fixups expect nodes
that are not present here.

The DT relies on the bootloader to:

 - update the /memory node
 - add all firmware carveouts to /reserved-memory
 - pass the command line from the boot image

The carveout addresses are therefore not listed in the DT, as the
bootloader allocates some of them dynamically. I can describe the
fixed ones in the DT if that is preferred.

Firmware behaviour
------------------
Two things in the stock TF-A affect what the DT describes, but not the
DT itself:

 - TF-A rejects CPU_SUSPEND for about the first 40 seconds after boot.
   The vendor kernel lifts this earlier with a SiP call, so with this
   series the idle states only start to be used after that time.
 - The DSU PMU registers are lost when the cluster powers down. TF-A
   can preserve them (PRESERVE_DSU_PMU_REGS), but the MediaTek firmware
   does not, so DSU PMU counts are only reliable while the cluster stays
   powered up.

Testing
-------
Tested on a Poco X4 GT with 8 GiB of RAM, using a minimal config and a
script in the initramfs. The results were:

 - All 8 CPUs come up and match the DT (A55 on 0-3, A78 on 4-7), and
   CPUs 1-7 can be taken offline and brought back through PSCI.
 - The cache sizes and geometry in sysfs match the CCSIDR registers on
   every CPU.
 - The redistributor is found for each CPU, and timer interrupts reach
   every CPU.
 - Once TF-A accepts CPU_SUSPEND, every CPU enters the CPU and cluster
   power down states, and the system timer wakes them up as the
   broadcast timer.
 - Each core PMU counts only on its own CPUs, and its overflow interrupt
   arrives on the right CPU through its PPI partition.
 - The DSU PMU counts, and its overflow interrupt arrives on SPI 18.
 - The pin configuration of the UART0 and keypad pins matches the DT.
 - The volume down key reports presses and releases, with no bounce
   through the 32 ms debounce.
 - UART0 output works at 921600 baud, and its TX interrupt fires on the
   expected line.
 - About 7 GiB of RAM was written and verified with no errors, with the
   carveouts added by the bootloader.
 - The watchdog resets the board once it is no longer pinged, and the
   ramoops console log survives that reset.

UART1 is disabled and was not tested. Only a minimal config was tested
on the device, not defconfig.

Tool use
--------
The commit messages, this cover letter and the test script were
drafted with Claude Code (Claude Opus 5.5). I reviewed them
and tested the result on the device.

Based on next-20261201.

---
Changes in v4:
- SoC DT: add the EL2 virtual timer interrupt (PPI 12) to the
  architected timer.
- SoC DT: wrap lines longer than 80 columns.
- Board DT: move the keypad pinctrl properties before the
  vendor-specific ones, as required by the DTS coding style.
- Drop the keypad binding patch, it was applied to the input tree and
  is in linux-next.
- Drop the dependency on the MT6895 pinctrl series, as it is now in
  linux-next.
- Rebase onto next-20261201.
- Link to v3: https://patch.msgid.link/20261123-initial-mt6895-v3-0-95c46597e63d@gmail.com

Changes in v3:
- Drop the watchdog binding and driver patches, they are now in
  linux-next (next-20261119).
- Board DT: use a zero-size placeholder for the memory node,
  instead of hardcoding the size.
- Board DT: order properties alphabetically.
- Board DT: drop Angelo's Reviewed-by, as the memory node was changed
  beyond the requested property reordering.
- Rebase onto next-20261120.
- Link to v2: https://patch.msgid.link/20261113-initial-mt6895-v2-0-4ab0aa9fa391@gmail.com

Changes in v2:
- Describe MT6895 as Dimensity 8000/8100 in the commit messages.
- watchdog binding: drop the mediatek,mt6589-wdt fallback, as the
  MT6895 reset layout is not known, and drop Conor's Acked-by.
- New patch: add the MT6895 compatible to the mtk_wdt driver.
- New patches: system timer and keypad bindings, pinmux header.
- SoC DT: add the cache nodes, CPU capacities and idle states, the CPU
  PMUs with PPI partitions, the DSU PMU, the system timer with a 13 MHz
  clock, the pin controller and the keypad.
- SoC DT: use IRQ_TYPE_LEVEL_HIGH for the architected timer PPIs.
- SoC DT: order the nodes as required by dt-check-style.
- Board DT: add the UART0 pins and the volume down key.
- The series now depends on the MT6895 pinctrl series.
- Link to v1: https://patch.msgid.link/20261105210622.523747-1-asalde.le1@gmail.com

---
Alexander Letuchiy (6):
      dt-bindings: arm: mediatek: Add MT6895 and Xiaomi Poco X4 GT
      dt-bindings: serial: mediatek,uart: Add compatible for MT6895
      dt-bindings: timer: mediatek,timer: Add compatible for MT6895
      arm64: dts: mediatek: Add MT6895 pinmux macro header file
      arm64: dts: mediatek: Add MT6895 SoC
      arm64: dts: mediatek: Add Xiaomi Poco X4 GT

 .../devicetree/bindings/arm/mediatek.yaml          |    4 +
 .../devicetree/bindings/serial/mediatek,uart.yaml  |    1 +
 .../devicetree/bindings/timer/mediatek,timer.yaml  |    1 +
 arch/arm64/boot/dts/mediatek/Makefile              |    1 +
 arch/arm64/boot/dts/mediatek/mt6895-pinfunc.h      | 1524 ++++++++++++++++++++
 .../arm64/boot/dts/mediatek/mt6895-xiaomi-xaga.dts |   87 ++
 arch/arm64/boot/dts/mediatek/mt6895.dtsi           |  465 ++++++
 7 files changed, 2083 insertions(+)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261110-initial-mt6895-16ef1b1aef55

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>

