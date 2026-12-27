Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798370404;
	b=X8SfBzopv3B5XkNEr2Utw+yvtD/4NDOX9ls1cEYcmAE7udsWaKxPbpsn7FabbGIZ5OWA
	 orVDdvGynIjahnhPKh1Ka9KFuy7zOst6kzHQokxKv9DNCzK46dsdfvdsnPW6Lg8CSPG9Q
	 uwwEwUcjjtjOr3Z2QYU4AdHf+K4jNuqdWALv304zfO/pbRovI4d9n2QKPb7h3FEE+zf6e
	 B/7YYLP/obtFI8R/BWWU/EUyjylqCUX+zJKnVx/dpV+wTQiERCkiYwqcofMaAfYdvtiHt
	 dFIVBugh8syqkVYu6abGMWNWo6eiQa+b0Sli/KZBKAMVJGExLtEVhL1CIenVtfHsBZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aGFDw4KyYdhQuxmvE61EOZkM7GsJjAB8DHzAJKsgJAM=;
	b=QPOabF/5id/e+0j/w17PKObIHA4LbS18RdX9ZAGR7WP92B0GWiMLIZ8wKS95IoFhIGYJ
	 UvtdALd1afCeMscCuAkCMaXFkUppUWgL7GtyLRv0SGrLMt3CHggOidPWVvRbJgX9OLyEw
	 +tIgjZ289d53OakXL+/Z6fBv1HiT9lH54VN2bEOgRvIGFTMQpwf8QaGKk/c8umY7nawVx
	 bVpaie6O9c+aaqI3txobdr11xxuH/VOu5ZCf6ph0IbGI0m8pe29D+m30ac7sxnS7GHVDz
	 jpmVR6odC+ZWO0+0+gSOLR8BLRDCJ3p34tcORodKmsO7Z158ReQoMxXCEqEjtv5pkrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8uYefjM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10202606A31A
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10202606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8uYefjM
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3c31b235ab3so34074391fa.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370402; cv=none;
        d=google.com; s=arc-20260327;
        b=d/HeScxq75ZIN5mDRgmv3h4Le1VfnJ/1q9u/R3mhQd6OBwu8Pfy+o7ms53TnUU02TD
         LJA6n+pJiSdpI92G1r78yvJGqREhpxrmj2PUwKsMUluc6zzEXo6i4xswdo9V5sPlOk2m
         Kbiln8eYs8+EvB9ycx4xGBO9xgxI0CPbtuE0+pt2xGIUDif4/YsYBZOpaxVXB0DAs/fW
         a4SoIhuPWRCNMbKnd6Crq102EoOQT9Uiu8Y4cl0CLsWNFrf44UM2s4/PKgixmKEmM6JH
         D+VjUKxIQp5oB57iQty13guMzrkQoIbrqcTUEdG55WPPOphmiUl+GKVmqYxaI/c3eWw/
         GIvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aGFDw4KyYdhQuxmvE61EOZkM7GsJjAB8DHzAJKsgJAM=;
        fh=LI6uStYQT0EmRYwCeRswy69ZlKLRY6C5TerqJUkQKcc=;
        b=OfjJVPyI0yE7N9aqmLvUt1vrIfrQ3DSrNF5MHRvq53CKVnSXgFs1PX1+Ww4td0gBw2
         TbD3xruJmftgu46H4kfiaCbWHfDh0sSxfGdsTpZEvpl0jy6GmXbSfCQ98iV0YhFkEST+
         igvHExOTlqmhfQ05sHYuYpJHswa3lYi6cayPE0IP2XCxtX0x7jaHrxfhaapdy2nTbcdo
         tIfbQaQ0Ulo23swQBmmXETy/ynW6MRmg0mMZhL3BegWbvKz4LLdTjpcNf3iD/BOo8njf
         DCjUMhCV01cVRpSQFdE/dWj7I2B3YY77RVVSameMMoj701AoKAxwa7uYSLoHyq+gE4UY
         zcOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370402; x=1798975202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aGFDw4KyYdhQuxmvE61EOZkM7GsJjAB8DHzAJKsgJAM=;
        b=v8uYefjMLpehovFPF/xpVPfyeTskf2KSjwu1XnchkmwxSDZNsDhUXGlcifC3RPZgzC
         5SzaxvFDDgLzAnUbhpmlWKiWxeqEognRUfcm83rnD5j5kkSCpOyiJCd8kJIWQ+UHFL4u
         ysjOQZfhRtRQUv/fMaNWiiSVhqcaYOa86TJV6M2DY3Juoyi1K4iBkxNkNdhfeJ5EnutI
         cg4R/oiZrNMFFr6TCWsZJ6cAPzcXJr2kA4nMauaS8CM7HCsYDK3rd2y2jWaMhD6/79rC
         gaZ615WFYpmmsXbNC5NW4yAsJRTQXVnH9rAoh7jdh0nKkyah9SY88D8f55BrWTpwrxHJ
         FuJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370402; x=1798975202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGFDw4KyYdhQuxmvE61EOZkM7GsJjAB8DHzAJKsgJAM=;
        b=zQYinbsfy6gZlHuRZM3cFBRfjURQMOvL9teAeuamIsZ3L2eBPMI5Itv8G3TLjDH8x+
         wxmo6gDsE3fhM8yQJhKdTfQaF3ykIoabp9Cd1wp9tnTITWo6j83mjZZ84bLVcUBQ/cEx
         s0aPKcq1nzsfyVvnuOvibNUtLhiN6Qfxg0IKVqr1XLJor0CGh/rl/gaou+dn9nFf/MKr
         a7cHZBS/4lIGT4mZq4FAyGuk6D9vCfE4xAzv9rXi9Ds1GOgqhBvaTnZSwtnLLhUALdQc
         jtPUga7bA2EhF4f05lsKgsF02isdH41OCnbn/LkUuD9bxmq6d6onoa5t87wqOSYHy3FS
         o1DQ==
X-Forwarded-Encrypted: i=1; AL+hErEkX4t7IgMHPo7Equ0LvR7ec8BuN3m4mm+LhaFTsVyQTptP80/CdJd4Juyt2F1h/bDSQSEaCxrN359n+mE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSDc3pJsteNDy9D39TIojbUn7hWExfYO6pESdhh3gtjgDOPyeJ
	S0rfasQXKrUI0Uv97si7DG7GEsFQ+qOCo2fDS7zQaq5laYaTq6S7TF/6Y6sSVozzJS8+m2ciw62
	EefE+3WpjPBwMEaVloYnHLy1cVVKwmlQ=
X-Gm-Gg: AZFdTZdlol18rDCNl54VHCQjSuvr0wNioT/8YOuZlI9w2HhyeHZTk+Ni36ZciRIWaFW
	bAJHzDrKE1JzB2DLMsKeWJARmhkRMvHCTV7J1z8R20XbArqV28SO02WLLwmH4qc6IoVyfimBJuh
	EvlkNvetPuVD4sVA+qOZlgpHjL1l/IXR6ed7fiGs53vrMn0zeBLjC4eZ6f/AZ1QGI4vJ6UOhNvA
	JdDHUDQRP4VAXZbHxsxbc58lMKPDvBefTkm+zBCYJnr9Xl0/THsBlenW/ehaZmWKThVO7XAsRO3
	xWHyOzw8Zce7lNq8O4KKFofxX5IZw40nQ+7CwiY8bi5PwENL2teiwE7HwZzEQfeqwFAHXvTN8Qd
	UcIeLxKoaolc/XEjpuIGc2g2k8rsCoAjH5eFZE1nmyV4DTJfqIPMyDioa6Q==
X-Received: by 2002:a2e:bc1e:0:b0:3c7:c3ee:f199 with SMTP id
 38308e7fff4ca-3c7c3eef2e2mr8731211fa.7.1798370401926; Sun, 27 Dec 2026
 03:20:01 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-4-kanchanapsridhar2026@gmail.com> <sashiko-outbox-283875@kernel.org>
In-Reply-To: <sashiko-outbox-283875@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:19:48 -0800
X-Gm-Features: Aa3M54oMBDGEEtGUnKkp2HxeGjIVgOhCl8_EhFX37vDNUUS3f1ksLUTKJN5iSN4
Message-ID: <CACpmpodZbMeXzUo5h9BkpCDX69s19q-s5t_jep=BJ=kne7bBYg@mail.gmail.com>
Subject: Re: [PATCH v8 03/10] mm: zswap: Store large folios in batches
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: zswap: drop or fix struct zswap_store_context in
>   zswap_store()
> --
>
> commit 88eb352381b6dc22b532ed96116f60ef055281be
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Store large folios in batches
>
> This commit replaces zswap_store_page() with zswap_store_pages() to store
> large folios in batches of up to 4 pages, and introduces struct
> zswap_store_context to hold store state across batches.
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index b3d83b932caa4..87613267985b6 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -225,9 +230,17 @@ struct zswap_entry {
> >
> >  static_assert(MAX_NUMNODES <=3D S16_MAX);
> >
> > +struct zswap_store_context {
> > +     struct folio *folio;
> > +     unsigned long folio_start;
> > +     int nid;
> > +     u8 nr_pages;
> > +     struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
> > +};
>
> [Severity: Low]
> As reported by Yosry Ahmed on v5 [1], can struct zswap_store_context be
> dropped?  The commit message says it caches batch-invariant state and
> keeps parameter lists concise, but it mixes two folio-wide fields
> (folio, nid) with three per-batch fields (folio_start, nr_pages, entries[=
]).
>
> Batch-invariant pool and objcg are still passed separately, giving
> zswap_store_pages() five parameters instead of four.  Declaring and
> zero-initializing zc at the top of zswap_store() also keeps the 56-byte
> struct live on the reclaim stack across shrink_memcg() writeback I/O.

Resolved, as suggested.


>
> [1] https://lore.kernel.org/r/axb-okm7HaiQK6N2@google.com
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.73=
33-1-kanchanapsridhar2026@gmail.com?part=3D3
