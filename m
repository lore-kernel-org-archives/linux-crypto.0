Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405897;
	b=D2cDoBofMI1c7Su+VyEhP1G/dMLoy71mOg9QEwT+5CIflDhV/k+mU/MUalPEmNKZsVO4
	 8Xmq1e12CLqHx/E/Cur9E+JFMM+/Xvi/ZO6n0xF972WP7JUtyKUyTwngu5eD8RXZQYF3C
	 ukpfiJUb/wjobimoJHPfc3SoPQ8hAxcC7ojWsoRO2VV0kxJHhFD1F/mWxiTUOk6GKGgqM
	 hfwoA5pW7Eek/jZH07L1PltHU8g2d7eVD8m/H/HO4SFoA54KwWvNbqdCcHKa+Vc0n1Xb1
	 5o210j/mZsOJUf3oMchz5qzsmd4eD6hyqjE2mH/9+63Wly/u/X4iS4bpQ9KzgYRlaSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405897;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dR3AMuqicUROY2YZAw5JjktjmC34zDpzQrWXXh8WApo=;
	b=f+Qsfo4ow5Ohz3aloBqh5Cn2IpephjiIKaRV5WnCV6cCxKrDjlTe3t4kI8iW3293uzaQ
	 DWq2OOzh1uY4iHYoOKfgx/wX4yN6Chv0mHDn5Z9XGAs1P/dXiH3w/Hwj514PKuYy5yXC6
	 d9QGlVJ9aYBc7ZKKECVP7TqtBzbibKVRkLUVQw1i/bdPsak8LtNB2AgcrsglA+/OKNkWj
	 3moEHh/vDR/4nts/iFijXAcnKM9KbC6R9rqFrXM18v9buQeYj3Fr2j3h1MOlPxX2HKoyo
	 lIKWkEm/8Ctu/5/BNnSQeRvlNvQ2o6WasvQQ1vCGdpAK5jfJ1MKoQkrsyoU47+8uuLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2BC606A32A
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 21:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA2BC606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86667bee4d4so2736919a34.2
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 13:11:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405896; x=1799010696;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dR3AMuqicUROY2YZAw5JjktjmC34zDpzQrWXXh8WApo=;
        b=rXlr4LFY0ih9SKbJyAu/LBhwOLI5esQ42qtDNAVqtNzwrzbL9k99+VJgigywMTwunK
         vrW0yPZ8qkxTJFd6xyN3+BPC/Hi4u7CbR+CcA6bxNNuj/r0K0Ygp/PoXD3THRDQlt3wW
         H6465ARbRYQCa6UmfQJEVtOqeoThVZMdjTpF7o+eSvJpEChv3LvscrAsKSR2N57T1hKf
         UyH0KQuIwiOBtVO2yQMaIlzFaSTaOYlELoaMbbsB22CNsSpKlPoXyRVHlo7IOfOXTS26
         ww5NceEf2mbqbojc2Um9VydKHY1GAxEDK39Om7SDIcNGbK/qjC43XSMeHpv3jsL12IPQ
         9jgQ==
X-Forwarded-Encrypted: i=1; AL+hErGb6TekSrrNKW7CJj1VWrMSnYdKGwWGUeVkd32edS0zkNqbvWKspm97MmZd8Mfeg7D8lK5Fj8pRAjC9zGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKoblfzU/xBxYfG67QfswHbGNh3/OKh+oheF5JEPc1xraleKbB
	IsA6z7/LMO1/uVqbGrPmGsxEod+dfthskeQlgc7byABDXAuWYtcJ1eLUN2JktGSojdl2ag==
X-Gm-Gg: AZFdTZeTMFKOTTauBDyaD9WtlI3qXpMWBBo8Jrqzjc22480tv78SMi6JlvYEbrk7CYA
	wSjacrEUzRxJLxtMveBLersBdRG7E/7Li5Yhhd7SjbetISTGu/1XtNYfdpSHR9QT+9rSGDW+4+T
	fPWvQNCwQwEXakAaFs/ygW3CobKXh6KbE7gfh5Xb5phnVPsiIksTMh5X6Vnp+HXgwnqmSDuYM9L
	Dyrnm9Owp1oaxL4MJnLKQUklZGRhNuKGMoPBYMFl3Cc8PfEGXJcdiMOQmgB5z58h3xfBIyqIhZo
	Bt7hrWNjqsAhlWJpNwt9JhG5BNmDbT+/AeJF/DfW8gWPFIEXWVe4K2iKel1eUMSN0AL1Ycguaij
	MeN6BiNl13Yl8pgqL+5xxzJ7b9fWkWUxspfIAkU0q2Uzvwubj6DG3nmmWCTnXVXavnpaW6aV8g0
	tTW5FNoXBfh1RR7snW4ayhPXbdrLGsugJn1MFG1CM8ZkYuWTz4L9Wc5X7IIB7CroYXaHR6uy9yY
	TjOZ+uSCll0dcqpOQo7dQH0rrkQEo68CIoS463JsbHe3fFrTUeWPVoq7d03Yl5lIZkBCxxhdfJI
	uDJU0qkGUlcVLAWfL+VY9sWeH3lk6xJBFsMfG4sumR0wMDfbsQ2T1htdBSl7xH7tFTY9ZrygToN
	TaktjgQ==
X-Received: by 2002:a05:6830:440d:b0:868:5a47:2665 with SMTP id 46e09a7af769-8685a472b03mr1519648a34.11.1798405895754;
        Sun, 27 Dec 2026 13:11:35 -0800 (PST)
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com. [209.85.161.49])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm26481052a34.3.2026.12.27.13.11.35
        for <linux-crypto@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 13:11:35 -0800 (PST)
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-702fd86d674so5689996eaf.2
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 13:11:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGs1cI2rCasGj4vfv96lu5wZ/Obaab9aJZq44xh/qGPqxosWXfbUn1GFvdLkHE7vkfuK7RANfRlOam550o=@vger.kernel.org
X-Received: by 2002:a05:6820:2d49:b0:725:4b0f:bbee with SMTP id
 006d021491bc7-73ac59031f8mr12464036eaf.48.1798405894922; Sun, 27 Dec 2026
 13:11:34 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1798270512.git.lukas@wunner.de> <4285cf28ebd2a5c9821f41c32116993b81f3cdf7.1798270512.git.lukas@wunner.de>
In-Reply-To: <4285cf28ebd2a5c9821f41c32116993b81f3cdf7.1798270512.git.lukas@wunner.de>
From: Ignat Korchagin <ignat@linux.win>
Date: Sun, 27 Dec 2026 21:11:23 +0000
X-Gmail-Original-Message-ID: <CAOs+rJUgJWU8O4xNJUDpxHsTCmB8utseFTwOBPz5mT_jH_W8hw@mail.gmail.com>
X-Gm-Features: Aa3M54o5SYskyeSEtfJJ5G6BJz5o9643xCnihkKSKe68sckLipNYlqA3pbM78Uc
Message-ID: <CAOs+rJUgJWU8O4xNJUDpxHsTCmB8utseFTwOBPz5mT_jH_W8hw@mail.gmail.com>
Subject: Re: [PATCH 2/2] X.509: Support loading certificates larger than 65535 bytes
To: Lukas Wunner <lukas@wunner.de>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, 
	David Howells <dhowells@redhat.com>, keyrings@vger.kernel.org, 
	linux-crypto@vger.kernel.org, Orjan Albriktsen <orjan.albriktsen@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 11:41=E2=80=AFAM Lukas Wunner <lukas@wunner.de> wro=
te:
>
> x509_load_certificate_list() assumes that certificates never exceed
> 65535 bytes.  That limit can be breached by quantum-resistant algorithms
> because of their huge signatures.
>
> Support larger certificates by migrating to the new asn1_decode_length()
> helper.
>
> Signed-off-by: Lukas Wunner <lukas@wunner.de>
> ---
>  crypto/asymmetric_keys/x509_loader.c | 15 +++++++--------
>  1 file changed, 7 insertions(+), 8 deletions(-)
>
> diff --git a/crypto/asymmetric_keys/x509_loader.c b/crypto/asymmetric_key=
s/x509_loader.c
> index 373b510..9d75025 100644
> --- a/crypto/asymmetric_keys/x509_loader.c
> +++ b/crypto/asymmetric_keys/x509_loader.c
> @@ -1,5 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0-or-later
>
> +#include <linux/asn1_decoder.h>
>  #include <linux/kernel.h>
>  #include <linux/key.h>
>  #include <keys/asymmetric-type.h>
> @@ -8,23 +9,21 @@ int x509_load_certificate_list(const u8 cert_list[],
>                                const unsigned long list_size,
>                                const struct key *keyring)
>  {
> +       size_t plen, llen, vlen;
>         key_ref_t key;
>         const u8 *p, *end;
> -       size_t plen;
>
>         p =3D cert_list;
>         end =3D p + list_size;
>         while (p < end) {
> -               /* Each cert begins with an ASN.1 SEQUENCE tag and must b=
e more
> -                * than 256 bytes in size.
> -                */
> +               /* Each cert begins with an ASN.1 SEQUENCE tag */
>                 if (end - p < 4)
>                         goto dodgy_cert;
> -               if (p[0] !=3D 0x30 ||
> -                   p[1] !=3D 0x82)
> +               if (p[0] !=3D 0x30)
>                         goto dodgy_cert;
> -               plen =3D (p[2] << 8) | p[3];
> -               plen +=3D 4;
> +               if (asn1_decode_length(p, end - p, &llen, &vlen))
> +                       goto dodgy_cert;
> +               plen =3D 1 + llen + vlen;
>                 if (plen > end - p)

My AI agrees with sashiko that a header "30 84 ff ff ff fa" would
cause an overflow on 32-bit systems, pass the check and create an
infinite loop.

>                         goto dodgy_cert;
>
> --
> 2.53.0
>

Ignat
