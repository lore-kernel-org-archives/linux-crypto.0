Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476759;
	b=fYW6RfJ2VrG10QHdm4ru/nv9Qm3M97i1DMBcGPTKwc0wRbdWFvkSxVIy2QPVhBWDy8WS
	 Slh/jmMFDoQ76TutO3F1FfjUm2O1n4JuHdMixHzk8RYqhhvrC17lgGMdnjugH9NOAdvwE
	 0n5SbK51RkNa6yK//Jrd74u0PCve0TUrDSQwxCy/Vh+aMRUkFLJ9Nan7VrYG5ZZYSV46O
	 Y2RKvJYPPZrdDn8qU2w1EVCf2FVVNEIAjn8OVgePFuOUJKix0lbHw8ZEz4ZL7UMzfGAHg
	 n0Zc+SA35bi/Ghu4zVZEupcS09NMR+otSU3m/RV3Qsv/lBQFiqYf9T8fin548HKez3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6wElejxXohXYR9JCLiCWElGNNsEYMcgirhQHHMWyUSI=;
	b=GIizNe5LQ587NYEAeDp/Zy7LPCCAi4OWLgqI7wCbnjnkDOF4oPZpOYqXVN8R9O0/e93H
	 RrPJLNg1y/77UO8PLiKnn6PaTIUEqp+TOIpeo9ZX8OEZK0obLvkQ3r22sWG91Ay0hDwv+
	 /Jl6E533ov5xNytetkI1S+KktAJJglUC9Ju5Kb08RJ1imKdR8vTNU/t2EX8herGKkfuQh
	 EE4+Fyd8lZy1LrMRcRJCn9TJgVocmHfFdWvbdldS1Oag1RJYi1GD32+Qjxw9kNP9NIQiZ
	 JgwnwVKTRS+FzjoRtZhYINDeNRHK5fcpSYuSI/fzIv4dHap6LXuero3UxROfUOX9ZrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVqs9l2C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FD2606A333
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 03:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FD2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVqs9l2C
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so5355775e9.1
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 19:05:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797476757; cv=none;
        d=google.com; s=arc-20260327;
        b=dinf6bWFp8DvXe2MiZdEQPdOP6YB053gIlovg4JsiUK09Ryws4z8Dc2a/GhtJRtW4q
         7Jzg5NSS9GabHs9GYqhRt+kx6RjRqB512hgPk82fUHVIiJFtEgdkfv20XXNH3vo+pNe7
         +IY+OoGmLKFDRjL6Dx55SAYQs3Uy7SdE4FrrM1KJ//tFPO7rV8BoA5NkgG0pj8UN9DFg
         8MsPK4K/+fCj4n4sa6Th74cjoYIL5CxSybaUp/da9AuznQr3dlkfrXgC2EnqM1Pl7yY+
         rvWsLqM/bWOkctNLwbL+yYgRaZ0M1kstv0mXptLC3lN3F2pVjfMKxvl7WPSLEgxOLLYO
         VSag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6wElejxXohXYR9JCLiCWElGNNsEYMcgirhQHHMWyUSI=;
        fh=/DpHCudZJQoE3pPPcBizGh3y1bPKN7Hk7crUcQp/R18=;
        b=bOkgw1cAbtOlx6x1e8K/qRew6ODw+YVJYLK5gThZ3I2BgbXWV1fXO1mlF66PsYucpN
         1CsWWNzQ53RHNTcdJQgAXbu6rkNRT/XWKPRqhSxia9FpYPIK/5UyOWEXcVnL0WYc7/AS
         WYZau3azz59G1nGXMGNcMp7zpdEuRyalZKcT5ei0Xqzqf2vp8jHUx4o548DuR80r7XtH
         GpfPj+v00EyN5BcAXycCBx2y51HwOsBfjOI4dzbI+GOkV5YKjja3yKi9WSF+XMPDnPfK
         OnFu+ITvXy4cV9MuDjU2H42uweS8565mQ0h0qsu/jhJnfjlMHfZ0tL96T/vy1jNH1RAv
         uT5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476757; x=1798081557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6wElejxXohXYR9JCLiCWElGNNsEYMcgirhQHHMWyUSI=;
        b=IVqs9l2CP1T2YaupXYWZxEHXZ7R8kX5j9FpGELhZevHRkoqtWE6iTKY3pfzxxa0VuR
         hlNYjgL2bU8VaA0js35fVMdgHkZo//z1p1svNR0XFe4klQs3N7cXfuXmHojUgseE4v4T
         uoiKmnkRUuo1OeP9xLmeuNCravweQoKhbKfetXqsp9NXzM7E/IVyPyS4VBnjf5EQiAKN
         lA35tIZAXpEcWiqngLMbBFm6pbONCPuQ6+Of7WTL3YGLfP3cO6UjXBWIVO9NpVpKTKuS
         /UaYdsOsWAmtiFRen+yQGZQtYiJ/1LhJXp+GyXLTytzIK5efiTqAltu3/OtAAhYTLoMW
         GL+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476757; x=1798081557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6wElejxXohXYR9JCLiCWElGNNsEYMcgirhQHHMWyUSI=;
        b=xBSRLIxj8oA7OkRiM3Yk19llAf4RtS9ooWQkbzQb3ePqwvg9enIE5gLxtjbPIGDUJe
         ftYhJQyEw68P0lozZSgkwksq8hyXW2MkvR6GHAQn9UEsEbqtV+SHWbV9IY3m0V1xWWRm
         i1UcQgMgfzYsoYPy+cwek+6rBvNSznu57jCbh7UiarvgYlJDK/QcHagZz038lGve1czS
         ovByWeBuS6tQGzKm2hqUC023iH3qhhhizq1wq5ye/Z7OBiGGHaZzYvmPGzjcMIn9u9L9
         tGJCztQ3cVq+PYmZhfNtUDnARSrJNkcR7PclWaKW55TNXNVQRvu+q0zA4Igv6A7yir+J
         f34g==
X-Forwarded-Encrypted: i=1; AL+hErHA8nG7pwsEOY91+O6lli3zNUukjYzmtT5VmPXRry34EvEK2HitxUPSblEGaCKhpa6/V/Uia1n/6UtfncA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ082YQ6M+Z839Dl6oBEsoXXOGRH7Aq0I1WcDyK2byC+GIhaRm
	S9lzZeAfN8W+0G9hqgJtc/HFzBHnXpi9Y6Wr9xQps3v1kCPW3zItvg3s2QQxtc1/gPs9Nrat2TM
	oL2Oj730I+v0ong0lUCJ4J5ClMAMsDHs=
X-Gm-Gg: AZFdTZcOOsHu09wLZP2X7s7fTX3mqfp5d6ld/F/0/qTXAMJPvdMPEmN3HL2uou+/IxH
	o9gnaBRrXR2PIA0u5VbYl64S9O2Kh/9X5DkOr1/RHOJxIw4clhB/1BTJEZLZ90Bbqm+SGtDdknl
	WZnh8eNvYOhGKrPpDqZjexq5JcjNA3jbHyWp18NXxZes5NCZdTTOn0fPSSS0Iuu02BF4ofTSlCJ
	O4LtKq1nhfwDM4tGn25E/mJFX4KP4xHpIwrFASeqDEjfeS2d1IcOdDwf0jcgI3BHDLv2m9aiboj
	wnxN6Z/OTnEDa5pMaTkIBvMjnxqTZ4x2umpepvniRzFCw+FYd5ZNo/+Yx1tdypAugJD625Y6bFt
	dcB8GGI4+XyiIxxNgfITsxjP5bM1mTYcikJKJ4Z0jJVGgTfSjkyb2PILor4B2dhlKT6/2ebBIpE
	CwhGSBYA5nbJJw+FlD/Cqu3RjnVyVdiQAXtSQTeDXM4tPyGTn1z8dUcxRxs1rqTgH0r5AqovDoE
	XY=
X-Received: by 2002:a05:600c:3acf:b0:4bd:7fd6:e23d with SMTP id
 5b1f17b1804b1-4bd9e0f34d1mr8045615e9.4.1797476757510; Wed, 16 Dec 2026
 19:05:57 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 10:05:45 +0700
X-Gm-Features: Aa3M54qcwK0jh82s9ZflO65m4xYyth6t-2IhWZAgupP_LtnGbsXhtBlIfL4p2EI
Message-ID: <CAKEwX=MmGF3-QwOuTfdozJ_i_i-4=dG1+fkBMznvjktEjq2GMw@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:42=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
>
>  The batching framework established in this series allows us to make lock=
ing and
>  bulk-processing improvements in each stage of zswap_store(). One of the =
ideas
>  that has shown very promising results is to replace zsmalloc with SLUB
>  compressed caches and an RFC will be submitted separately for this idea,=
 that
>  directly optimizes zswap_update_entries(), where compressed buffers can =
be
>  binned based on size and bulk allocated from SLUB.


BTW, I'm *extremely* skeptical of this. SLUB might be more efficient
short-term, which looks nice on your benchmark, but on long-running
system it's really bad if you can't migrate compressed memory.

We've NACK-ed past allocators based on this criteria.

Also "binned based on size and bulk allocated from SLUB" raises all
sort of red flags to me. This sounds highly data-dependent, which will
be problematic with synthetic benchmarks...
