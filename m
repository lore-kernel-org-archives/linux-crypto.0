Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612493;
	b=tJUOLnx9SgsdYsyDnoX9GongYb2fDqYsB8qO1I0d37dbWf3mzMGj6CG4jeckkRDPdoM8
	 hto8mFGAXMg1amQi+bn/rUPlO24loQvD25ttAyOp+XVBeZwHOHsddo786y+UX4qCrd0ih
	 vcvmOosAjYCK9GxNC+1Hgn29dHAEDfwt2/F6KoKW/GTeV6gR0GPUjq98urdEDTqgiZaC6
	 UNwtOUSX744EVxYZ1cOgAsztDJm5HwlqzwTFluQKEgSrzbVoZMRwE9QP96KkQEcyNAVkq
	 O8h38KmrHGz8GBlPOPJdRKyg5Hpddc6hF51JVPiBP7DVbSf2N8Wb6vjGC8Emo5z4beQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
	b=DE98q4T51BFtT+lraRZmOJs7cnf2ME52kumo7A2zLfOpYgC41oei3mLTB59Che5505T9
	 36VBrm8SRVsRDOBZqs0MLDz/hHVAelgeBhSwL8J8C8x6U+bNBPaDNEBo7jvvrs6yW563A
	 y/f1zvJK115SWgUuv5KoTbrN0LLpAElo23mWaOa11cZ1ZgyZuvVrt3GgvdaV5F7qkefI3
	 txoL7zZ6lWaSsTSIhOKg2NOUytfUy9o6PG6C6d5PO1Q21ADOrqKjA91tXJW4y66YeYOFK
	 4odPDC11k4VqBb5Fr40JLEStScqtnivykF3Pshx8H/KCJW4zmgZoOd6E8U9XTCuqSrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UuJlI6eE;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4395606A32F
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 03:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4395606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UuJlI6eE
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso4350281eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 06 Dec 2026 19:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612492; x=1797217292; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=UuJlI6eE1UbFERyvhAL/VZzuzqfm2Ei2461t5izRpGnDdmrkkc4o2qM/evaHOeYgkH
         C/NFuCKVfKaJ1qCuYkpgaGS11ZqBaOa7NkMGxgP0XwkvPZ12bgTp+yWiaI/KcEOFLJvT
         qsG/uIdv2lVtRbybc/zqY5smeAImizJgixfKk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612492; x=1797217292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=FO6w8+74mdyb87EFovt61iEQJEP7m33vMbFxee47TrS9HToT17TZRGLUT+z5Gk8NNV
         LUVk+l4HcWGVk1/Nh/f3xfevJlEoP7CdoFniZrwYpYJIqBSzbELvLWKT+k1FkC5AzDNa
         4KhSTcaTPDQBBcgX9Mv2e4M1/YKHzyt6wYUrnbagaDaigVXMD3oJvHf7DrWvZ2oggvfR
         HzN4Du9m0o2Zjz2MPHxFccO3imSiI3dAvSSgYfHttGHI30j1Uy1vlwhEjGVqAmNV5jJL
         vlNiZqOMGkN7kUp8UtVviH6rVNOFC/qtqlu5AGeLT2RI4MPbMQeYvAxn3aNooS1qqOkN
         g/rg==
X-Forwarded-Encrypted: i=1; AL+hErFAwT1uwPF/5S9j1v9SiWONilkqQz0NRsLxZSBIxrVnJmONxBnzpSVI4qTAz8UrrB/nWrbIVqf1/1ANfX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUcm1mbYmlSKC/f0XScu4TxHQgjydsPs5TXxj8FFSJAOOwKbko
	s9mmNF+yEj9VFUdbTMCP5rDFkaGaXI4qJ9wS212suufWXnELRlv6NAqAKYqsP5/N1A==
X-Gm-Gg: AZFdTZfmQLsKuA7LR4vrn5rlN4A3PqhnUvBri8cEElsmp4lCmwR15XQ90O16QfjNNBD
	k/p4ytrJHfD+JtWZIVwXQbHyMqejNFHdE44LxGL+tYXZGTpNOYV+o57LJZyP69nYJ4vbnim0LZ2
	zOBugjOpAUX6eeFKHeMobyS0ix9farI7OCFkgdf/Xt0/FRDVDua3BWyBKlkCaWNy1QO5qNhY+rJ
	zzZAJ9KpWE4+jr5tGJufaHw7nrmwd72hYjFmrWiIoHTXpgBjGa9YFsN+oVee0p5r4ZDiSWu4vQF
	C05VAAnVTSTcQ0Zt7SfWu06G3puL0Cdbr2YIXh8nqq5gVW4EVDX4poDGf4RchPsC4zko8qfG9e6
	+34EiyQRgQc+UMp4WGrm4Kco+Pkpc18xQSw+cuukMZIWrcqAp5maV+XX9aJpY/TwWDkJ6bj7XNy
	GcMh8rB4WQ0PAfpalbTrcwV/HEolaDqGFzRBurjgLyMi1Ax6GLwKzMugzrLJx9enots0bDBn2tf
	ljdF22HLYFiJH16VTIHBuhbgIcdEKIb7t08uBcRmE4L/YWsjPMErT3L6eDfoCaa4L8EymcSDXdc
	voZvVTaRghNi+OCKnHtliKHKCgYKlg19ZP0Yhms6J/ul9XFn3MCvA3m58whw79HPtzs5frovzWj
	uzXNIysXc4ck3qA==
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id 5a478bee46e88-38752142299mr9435113eec.21.1796612491748;
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm42751552eec.21.2026.12.06.19.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Date: Mon, 7 Dec 2026 12:01:22 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYg7RGyOhgTTheN@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
 <axYgcgKnVdGxkv2M@google.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axYgcgKnVdGxkv2M@google.com>

On (26/12/07 11:58), Sergey Senozhatsky wrote:
> On (26/12/02 18:33), Michal Wilczynski wrote:
> > lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> > LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> > than x86_64 has general-purpose registers, and tests for an external
> > dictionary on every candidate, even when none is loaded. On the 4K
> > pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> > replaces.
> > 
> > Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> > up the hash chain search without a dictionary": input without a
> > dictionary gets its own copy of the search, without the external
> > dictionary branch, which checks the maximum match length on pointers
> > it already holds. Output is unchanged.
> > 
> > The pull request is not merged yet. If upstream changes it, this patch
> > follows; once a release has it, the next re-sync replaces this patch.
> > Note the change in lz4_deps.h's description of upstream/.
> > 
> > Link: https://github.com/lz4/lz4/pull/2216
> 
> Worth noting that this and next PRs are not merged upstream yet,
> as far as I can tell.  Do we want to wait until they are merged?

Ah, #2217 was closed in favor of #2230.  It probably makes sense
to not take any un-merged PRs (now and in the future).
