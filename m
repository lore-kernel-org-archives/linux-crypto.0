Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989268;
	b=GgPvj11+Lv4kmihWBORAPV1HiHKm6ujNybH6bzP+oB8iwmE81j1Na/fGdOcFXPbJQRxN
	 5jXR9f5kQH8U4CaKpzO9D0zAslhv7jECZXcW0SsfTmMDlFZhHED68/D5eu8qxZxvMiUOJ
	 k49T0Q/IVvm5pFF/TL+ymx3ELkPBE/ahSc8zSsBTIP3twOIZODfS0uL8GSnZ+fnnVFqUH
	 6bavKoMQDKbp4TaH3a4uw2xiF77jKEXNN5SNTkR1ynDvbnsNtDAz95sRLflv9OX694RgB
	 cTY3iXECGN3D8WqlYAFvSYPz6n0sla4psEdLhl4mvm1tbmf2kyu2wfpcbS4S0wAtvgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tImmFBGuznighNMMOFecDbytSYoWnxdFvMVc394rNQg=;
	b=T4CKb+J5DxRbQ9Fmy/abeSDm35jhJuOsJinaiwAgURI1+r15NI//rAghehg2OFhRQ6aL
	 RweEB0N9a0UqiLWffY8rGGjPPo1SlSIUwsxDgLqQv7s9ennLrDloGrY1Vd+f+d0XLg5v9
	 BurhLYGcdbeUvrY9kk3KuXkIv1z8o6J5XslF0BkGbnhDhyytvbFqt75iFn+I1X7XWZHN8
	 WMscq62ZVzj0Z/QNw3pV8XwodA+PY+FP5zs/LNccwSaqdsjfwCXbqEvTkFVz+fhsUHAoX
	 uoRoGMq4hSwhoWu9Gaa7py9la/IKyk6pzvKStPD/iZY2sju0GxpYQNRM3duq0Wm3HZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qob2gfKK;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E060606A31D
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 11:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E060606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qob2gfKK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so6665425e9.2
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 03:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989266; x=1797594066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tImmFBGuznighNMMOFecDbytSYoWnxdFvMVc394rNQg=;
        b=Qob2gfKKMdMXb6B8lu0fgFA2PLkGeI/y/xC7gYlO4G7I7wUqzDLiXsMy4J+c33CVPo
         6M3kDGX/5Dl2Z5SzTjA7MOlkwlBxQ2koM31WkzNuHfseVUrmw4hK+NgDLEcbZFvefr2o
         Xnqz+oo9PCf6dNRwsjtPGP0ozzpsRNvh7/O7ChAyElBI+Rsl0MaTuA0D8JB604t29ZfJ
         mjUYDC9NuiZO7JsrpWhY0xZhBzQ0gXGUOw6035wUp64LwBdAKry0jUjw7xdCDZ0X/a0h
         NeDx3K4VYy8plG6HY6L3SdER+PTYbYaQV7xV3cIjKGKcNQ5nV1947Hhp2RcsLjlETfr7
         8yiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989266; x=1797594066;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tImmFBGuznighNMMOFecDbytSYoWnxdFvMVc394rNQg=;
        b=pVG2qqk+vXcTgdFg1+Aarxnmiryz8eVwi8z/KpQR13b4UPK1jpqRXkwuMgjAEa35G1
         pq2yshOhqVTEAVEFGWqACjsNk77rEjo+GpxdC1qP6iL7SnRPpkMn4+ixiN14mdge0zwy
         bGuq9D0/dRWVNAQAda4wfrHMydjpOutwNL3DMxjd+kVyqPnn9UN3/b3wr1o6vnFFYY4C
         pER3R2pZsNY0aTlqDCZ3JyjEBFvoBX8rID1nxJ6dZDdALj2IZ/ceqbGjf2yw+AJUlfAc
         tD2dudqFAoH9QD/2WD014Ji5E0N5KVesuIfI9m/1CORAOdIKEzw+y3r8C94NcWNbSlZ3
         YkHA==
X-Forwarded-Encrypted: i=1; AL+hErEgTqJq7BTH4bzoWu12oA5SKxOUSob/hf3hSIhWUbreZgjQXFBouRHs9zFhVk5/p8Gqu6+Dg8xa61Nb0Yk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IF3EuRqWSa5cbOrbBkdV2AXnyAlM4U19G9MrhFnTsz56H1xqM
	R8tr8sB0Rt6SYiN6adbGvUN/aayZ7jRB0TXC6aseGGgCzR2t+ti1C/FU
X-Gm-Gg: AZFdTZcApceNtmZkbP/vI2une7JBw6drxoYG7vR/ZtuKTFS35U7K8oNo4kxuoCuFn+4
	XZETxfW8yg0gIe7POx3ijEDtd9w26H6vgTlZ3n2iZbSsJqeim9R/De72R671nxn7w//7U+G1Old
	Ep8jKQvZFNb0meUh0VntUgNxStFA74RaxlgiQLdWaAxSv73vm+Cp8/TrpdF4QBucLmhqp2efEpk
	qUhyjVSrRGD13COaSbzpSO3+K5ao5lYuv8TbSbTC9EBkqgixhp7LB1u8c6Fe32d3iaSz2IQ95f1
	jdKUtk9afJ8s6P6jQQJgibPmRhLr1Gp27ItTJ1nC9mHOrYmWPa+sU0pRf83LTfQ+MlOFVFyDhfH
	jaMApdyMNtsIj56JyMp3rtqzwEqu18Aw4VS6tCDt0kc784uE96SlNKEBAuUIicMBfQ7Ic83Yb7p
	azr+mnThP6+3CgR6IZdLMQyH1d6Ebui0dfNIAfFqjseab+gDa1hOCk62pZyC3RmmcgQ13eYF/fK
	Po1YFaT+N9JkuUIIlUKZJNUbBFCbhRa99ZRDo0656Q/2+oYlKtCyKwq5m5OfX1SjoWqZIMToULw
	WCAvyYjmRJ6lBBwqBdsIERVj0tKwXte109NY80X7Vmg/pLFDvBadR2Tf+qVmIqW5RA==
X-Received: by 2002:a05:600d:15:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bc27a30da0mr40548815e9.26.1796989266340;
        Fri, 11 Dec 2026 03:41:06 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm35119875e9.3.2026.12.11.03.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:41:05 -0800 (PST)
Date: Fri, 11 Dec 2026 11:41:04 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Ard Biesheuvel" <ardb@kernel.org>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Saurabh Singh Sengar"
 <ssengar@linux.microsoft.com>, "Jason A . Donenfeld" <Jason@zx2c4.com>,
 linux-crypto@vger.kernel.org, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen"
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H . Peter Anvin"
 <hpa@zytor.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu"
 <petr.pavlu@suse.com>, "Daniel Gomez" <da.gomez@kernel.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>,
 linux-modules@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>,
 "Mark Rutland" <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
 ssengar@microsoft.com, srivatsa@csail.mit.edu, jloeser@linux.microsoft.com
Subject: Re: [RFC PATCH] lib/crypto, lib/crc: Select optimized code before
 SMP bringup on x86
Message-ID: <20261211114104.5941e346@pumpkin>
In-Reply-To: <8010a7e2-4ae4-41bb-9c20-637187a482b6@app.fastmail.com>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
	<20261210183100.GA1623288@google.com>
	<axrzOgmhllba6ahx@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
	<9e2aa4dc-0bfd-4491-94e9-45b8823352a6@app.fastmail.com>
	<20261210192427.GC1623288@google.com>
	<8010a7e2-4ae4-41bb-9c20-637187a482b6@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 21:59:06 +0100
"Ard Biesheuvel" <ardb@kernel.org> wrote:

> Yeah that goes a bit beyond what I was anticipating.
> 
> I do wonder if the codegen really suffers that much from simply using
> more complex cpu_feature() expressions, especially when they are all
> ANDed together. _static_cpu_has() resolves to a NOP for the 'yes' case,
> and a JMP for the 'no' case, and so there would just be a sequence of
> NOPs rather than a single one.

Could the cpu_feature() logic manage to support a logical AND of multiple
feature flags provided they are in the same flag word?
Seems like an exercise on getting the pre-processor to turn a list of
bit numbers into a bitmask?
(Which I did for the nolibc printf code.)

David
 
