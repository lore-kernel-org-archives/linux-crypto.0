Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835273;
	b=1w01b4pi9qT/p6IgWXRnAINJoFk0vmv9LwC54ol+MvOl5fcrdE7qI8NfnpUF4k0uCK8z
	 U3uAQWO96CgSvqt0W/7O6ieIpV0T3F7FkHofXmIFcDeuBFYlrGzLWhtIO9SOgWyU0A7cy
	 GkFIc1suVhSJxvvj0JUmc0GYeTlDX3qElo32WfkFO5LdcbhDbOj8QJoK8L7mFzZFG/ISb
	 sckpRoAzfrHO6ZURT762j/0dVgyHpsJyumYtK1YQk1EKhrxD5r+ZfI+tw/7H3oJLDKOi1
	 Ko/yjanTbllYSpxJzJpkMIMVZlXvyFOPPnu6bf5aDsUTa4VrsrielvQjiLSTVQdAEBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q35iuUsuF7v7apzf8F/QFrwPwdszbv6DAVI3/FlQYQo=;
	b=N+hXd/q288ramwOjPVmVWiAY3RyB83jeorAxxYvuAikfPHqiSF6/69YuZB40qRCI93rH
	 QPcUEFslaOovWMx/MzxYuquNeyctH1SAU19DcewG7m/SQA8SeUUye/SqpCyNsC6PTSy3x
	 +uKcNZNgPeGFIqEXD03nOWf52o11RYC+MaMI+Tv1oThmKtbQzcNu4TdADvJBIyJ4fosqP
	 /QxMhHUhLEOoYJMuDAsDRfYBM9PkpJ2lzZ3d9QXA18ePgbnrDbq5tQC6nTWB9i1+EuTbb
	 k9iMs8CiKo8zbw2eHZ1UF8qVfK0L160LAaDPmNsVbRr6b0dWe55Masa/ltOffdRTMaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnBAbBtx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E84606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 06:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnBAbBtx
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so976341fa.2
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 22:41:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797835271; cv=none;
        d=google.com; s=arc-20260327;
        b=PNOoDOFPtHNf+p4n58p/X0jFDBTComz3Lx+zLKJoJbsMY/QFQaA0hW7dqkHY6L9TYt
         l693geDOVMPVmnvON6ChBVpItL9XFR+VDxlPy5F77EnsYtW3aXG6cDGe9R6D5FiRj6rQ
         /NCF5tAca+2ONv0/6R8jEWTjepm9NR6gTwv/YQc4Cuez2XW0REeJ1Y03C5nBj3uGvvd6
         qEXi8hsLJdgTAafsNsQE2zNxSHuoruZC5DXVPgHPLyGXXQWXmy54edc/LioTEl3KUZtB
         0off7FNB43ykGxFIocAotbwe9rnWcq+AO5hgPaqnV7Z61TYcKcMFXtpRY6tcdryeC/vN
         NnSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q35iuUsuF7v7apzf8F/QFrwPwdszbv6DAVI3/FlQYQo=;
        fh=8DfVU6dW8UIuOrHhVP+g5m8R1VECZCArBg2YcK4IfRw=;
        b=fqJMt25nGciE76pvbw0Oxb8hAIU/l76ASFNnL7lJvhRP8K8NHfgciCCdYGheUNOM0r
         Mn1ZBkN1c0FMgUdyJDXQd2JV7Aoq7UIuz+wcp8ACmdWCLiB0ngXRrWO5MIMh/amsZjP7
         JMummj8zfB9AkRF+oy1rmstBpBtjRq79qG9+4FPKxP6be3Ee9wJcWTG7bcmPhLoh7u8W
         cvYwmsLe2HIlOjMkgxxjo7Arw1fRtUp8QarSLDT6yqNKBrkDu4zhgGCeC3+V04DKQ0Q0
         KHAQBl+j2RhyfG8glfvcs84cY3bxrsfwpzTZ3wHzNuXmHkAGf9/Fdy0Bf2MMBz28p5+U
         t+IQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835271; x=1798440071; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q35iuUsuF7v7apzf8F/QFrwPwdszbv6DAVI3/FlQYQo=;
        b=qnBAbBtxwidvBjRkkkWrsd4gFDbppgQiNqu/a4ktGojT++Und2Czz17azh9C2vmeWo
         sr+SGb7E50fr7ldKi6+mtoNBBdHzU0aix29+nE3Jz9jH+sB5XS4wfpKoTPPfPNytDUFw
         GekrSNQOL8TUNYtGFqdr+3Uk1EqKBknyPEvcY4cHQ1dLNsgO9c/K6fx/EjTitEO4j3qk
         57f3EY+IOfl7V3t75XyJ3eExRD8NbIjVunSwJzQ4XQzSXAZgY9ubZxWAHjR1/dWSkwRs
         ad41c67LB9iRRVb8F08o+KZB/NK4fsfQ2bLxM45uJdmAi/ukpFxrSiDvfziAk531DMlw
         k31A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835271; x=1798440071;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q35iuUsuF7v7apzf8F/QFrwPwdszbv6DAVI3/FlQYQo=;
        b=mGNPZIkDfOqICd2MfLbK6L3UALLDnWVXQK3YI8kgCratUV9vUihU5XTOJM73vqzFZs
         7xx+ou4havHAIObVE0vSE3IjIW21Bjqbiv1BFsPj9KeM+GExby3MItpggI6CQU6Bo0TH
         DWOEFqNzVoNCgkGGXs5/n4MdMyhxl/0okHQNN8xCr7wAj3LcHsbmmBc7IGKvt7iOTWT6
         nIDLRHS6Q240Dn8DpPVSjVJIzkseC2fVR8Cv/unNh8Yf1TYdGQ3LGp7tek4uiaG95BlS
         tWjYs2MOF6xGaMDyzxxK48jT4V8OL26v2zqAfVgfWFjl2/zrlh5G1F8/RoEGA0kHigbN
         AUqg==
X-Forwarded-Encrypted: i=1; AL+hErGksOmryhKXTlnpEkfBuae/0b7hrc51TsAk/0rf2EZdonZIM89a40F2UOzlHkaLEpb1v2FEeOyZ7lvsG4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/49vEqHhjEeSznTRlx7HnWmviXSPABBAPB170oNtTNugIrY8i
	gk41I/QwNb4MXbK4XA+XTqL/l4DrVYVMfTSvu1sPrNOS3y5uWPvwLJBl7IPlXTX2IIb82+agerq
	JGkXSJHEz5xqYnHodVtymz/rvrv49D2I=
X-Gm-Gg: AZFdTZc2XWjHLTkmOaQwWA9xI7c4gxZgCbd6YFa5zrATCkzppNMroAwsMdkhDSrZQ0Q
	3NU1jxG1Cza9rD55gVswFxP97Lz/qXgCkboXnlU8+AhXIS0pqi9b1wES3Rb6cT+YrytRFBvmuzd
	STTSTJKhL9r/rE4vTXgxe99dv9WD6Y65PWQ0zy3PgA8cf1yWeIHDsbJgRMs1zJpZfgPuEmFkXfj
	K3M9SkztRJSZxlQgsIDBq6Mq7iZRKcrPDoLRc8yi0pm8JrhBOWQAraoF27Fr952K4CH38N8ulTg
	MvaiyWYB5vGh9PA6JBay1XRGH9G/gMnlm9SqiKyQR7ejZaNgM8sxTuSwkd/IL2o0H7YwlXJFrMH
	baH6SnAjNcs+ZbcRG8NQNELxKYJ1BZxHjFAdXG6+XrZxYu++W9fWQPEluqlk=
X-Received: by 2002:a05:6512:3c8c:b0:5c3:a142:baac with SMTP id
 2adb3069b0e04-5c580a8179dmr1393449e87.55.1797835271003; Sun, 20 Dec 2026
 22:41:11 -0800 (PST)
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
 <20261215084216.426-9-kanchanapsridhar2026@gmail.com> <sashiko-outbox-272553@kernel.org>
In-Reply-To: <sashiko-outbox-272553@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 20 Dec 2026 22:40:58 -0800
X-Gm-Features: Aa3M54rY9vnDFzOrMoWVCS6SGwbz5MvgL0xC9mEgZ_-QuicDbw_IhQ4637sQavg
Message-ID: <CACpmpoc_uBqyiZdLMP1wiOiEQT7G-8C-hwrr5RHdkvEx1QyWcw@mail.gmail.com>
Subject: Re: [PATCH v7 08/10] crypto: acomp - Add trivial segmentation wrapper
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:43=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
>   -ENOSYS check
> - [Low] crypto: acomp: unreachable unit_size check in
>   crypto_acomp_compress()
> --
>
> commit 2b30fa9a0bdf87b494e6352d867b6ffb81e41e06
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> crypto: acomp - Add trivial segmentation wrapper
>
> This commit adds a single-segment compression wrapper to crypto_acomp so
> existing algorithms can handle unit_size requests and return the compress=
ed
> length or error via req->dst->length, and marks the hot-path helpers
> __always_inline.
>
> > diff --git a/crypto/acompress.c b/crypto/acompress.c
> > index c8b4b8589769e..48826c4f7e182 100644
> > --- a/crypto/acompress.c
> > +++ b/crypto/acompress.c
>
> [ ... ]
>
> > @@ -279,10 +287,37 @@ int crypto_acomp_compress(struct acomp_req *req)
>
> [ ... ]
>
> > +     if (unlikely(req->unit_size && acomp_request_isvirt(req)))
> > +             return -EINVAL;
> > +
> >       if (acomp_req_on_stack(req) && acomp_is_async(tfm))
> >               return -EAGAIN;
> > +
> > +     if (req->unit_size && acomp_request_issg(req)) {
> > +             if (crypto_acomp_req_seg(tfm))
> > +                     return tfm->compress(req);
> > +
> > +             if (unlikely(req->slen > req->unit_size))
> > +                     return -ENOSYS;
> > +
> > +             return acomp_do_req_chain(req, true);
> > +     }
> > +
> > +     if (unlikely(req->unit_size && (req->slen > req->unit_size)))
> > +             return -ENOSYS;
>
> [Severity: Low]
> Can the second req->slen > req->unit_size check ever be reached?

This cannot be definitively ruled out, hence, if Herbert is Ok with
it, I think it is a good idea to preserve this check so it acts as a
guard before the code falls through to tfm->compress() or
acomp_do_req_chain().

>
> acomp_request_issg() is the boolean complement of acomp_request_isvirt(),=
 so
> after the -EINVAL check passes, any non-zero req->unit_size always enters
> the preceding block and returns.  That makes the acomp_request_issg() che=
ck
> there redundant and the following -ENOSYS check dead code.
>
> [ ... ]
>
> > @@ -293,8 +328,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
> >
> >       if (acomp_req_on_stack(req) && acomp_is_async(tfm))
> >               return -EAGAIN;
> > +
> >       if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
> > -             return crypto_acomp_reqtfm(req)->decompress(req);
> > +             return tfm->decompress(req);
> > +
> > +     if (unlikely(req->unit_size))
> > +             return -ENOSYS;
> > +
> >       return acomp_do_req_chain(req, false);
>
> [Severity: Medium]
> Does the early return for crypto_acomp_req_virt() and acomp_request_issg(=
)
> bypass the req->unit_size check?
>
> Segmented decompression uses scatterlists, so a multi-segment request
> (req->dlen > req->unit_size) on an algorithm without CRYPTO_ALG_REQ_SEG
> silently runs through tfm->decompress() as a single unsegmented stream
> instead of returning -ENOSYS.
>
> Virtual-buffer requests with non-zero req->unit_size also silently execut=
e
> on CRYPTO_ALG_REQ_VIRT algorithms instead of returning -EINVAL as
> crypto_acomp_compress() does.
>
> Note that zswap_acomp_req_init() sets req->unit_size =3D PAGE_SIZE on asy=
nc
> decompression requests, so hoisting an unconditional -ENOSYS check would
> break async zswap; validate crypto_acomp_req_seg(), virtual buffers, and
> req->dlen > req->unit_size here, or leave decomp.req->unit_size at 0.

My understanding of Herbert's suggestion is to add an unconditional
check in crypto_acomp_decompress() if req->unit_size is set because we
don't support decompression batching as yet. zswap doesn't
special-case for decomp.req for the same reason.



>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.42=
6-1-kanchanapsridhar2026@gmail.com?part=3D8
