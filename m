Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797462093;
	b=bKVmETMPw+J7siakFFrhTDYBEn8IOExetegVbf+SMStf9FizuwgGzSVCTliBhb1/B4tn
	 /Rwrw8RGOuKXBRLMQOOlD2gphDDcJdY7QBwTSes9U0Yafdw3xFyeGvvgPVX8RbXdaZyqJ
	 K9bf9Bsg979Dc/STSZ2jIPpOqFSwMGBYtKmaPOW5X+hNAVRqvoIrto3BdWZI64rokgdWd
	 19/RojxrkPFhiZ06ubohcc5yyxC1+Y9VPqmBxKmPFcwih1R7IcCZOqsGWN8OiDVYHuPwM
	 r1BQAZ+No2mKOfzE3tK/5Po/+V3K1PGMe0rJ5WLHDIeN7Fq5FkF6wNC7VitlVDnwuSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xNo/JCZzPC3jfsnEQDuowk8JNgYvh/0G7Un10B83X/s=;
	b=g4+spFC+YVe1E8rCHc8BahRvyuEog1YckuaG9SruQvBZli8Uv1tbbRUf0XNRDJ9Sky7Y
	 +yHGZgJvjyjUJYG0bo5UsdDrEmpAFWaiKDrSNQYlKUWrBVdMQBfwG1hkSgP0vzubf2lU5
	 L0OEjZI3kvEkxc3gSDr/VM1ND2j7tHvhiVMQ1ZavuCkMFV0QkXIzqleCrH8kfG8cZ5bHs
	 k5mH66AX9Dz/LEJtmHgo8fIvp7AiCJbjuG1MEC+aI8xFgoCEBEb/XmRL/wogib6MEEOj1
	 1MK8oHylXsF3lZdQKlqNY9zsR80kVXct0+neLykdL9Q6X/lBhsoZf4dFI4jzVQ4BkWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azpvAr7i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B298606A320
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 23:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B298606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azpvAr7i
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f04cf66b67so24112e0c.3
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 15:01:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797462092; cv=none;
        d=google.com; s=arc-20260327;
        b=hkmRUmB1B8k398/hsz1sfy8oKLEz87GgYjs8SoUzNWTVm+byzDXlae47QQadpRl9h3
         jVR/x4M5gXG3ka8maRcgDVH6QJaUR5oLXBmWa0tNB7/tjHq4VXICZDsm6NrcshWk9XOt
         btp1Gyz0xmJrpmtZgvblD3q+Eam+hGch/7AhRwsjadLotlIyKstIlHNQ/6sCIp+F9j42
         5fYgWRX/XcTYJqnYsUcQX8G0HQdmb2la9+fEZQNgGxO9hx2vhc7huFeOWd1yEFZh7eDd
         r4FhaQi7oLTU1Kkkay9QYJVCwYBXicwNzRbZF4+QvndgDXSsskF1+jL6wTQLCN+w7CjM
         LSWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xNo/JCZzPC3jfsnEQDuowk8JNgYvh/0G7Un10B83X/s=;
        fh=kaJGaZzTvoIejPY4sUypvJcA0XrEx5ddzGgMB5NZF6Y=;
        b=TQoWyI8+zsUxsTn+R1LNsf8MhT93gQ5nVT25hmAGtsEkrOAN0Wsv9xGNVfSJS+PHcm
         Pbift4wgI9j13I0355OBrSy7lfNDp1s/tJQYk7x8Afro2ifglASKPzC3yHr2N/w1A3z0
         K+s781SCLMkK6FmMoFqwLvwP4RCNU/uivrUSPDzEyHBYzHfjncwgmDo9weK8YPJepXzp
         QM/EgbBlnYaM0QaEklC9LukCBihLHNjzewOqECMCzdxaXMS7AHD99xFsYgZCcNBAkwzn
         3UGC4obql6iHq4cPlucAwjvL7/PbqpbI2rC31Fk5YQO0DhQlJ6ZjUhzc2apVUlV8MRvZ
         6tTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797462092; x=1798066892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xNo/JCZzPC3jfsnEQDuowk8JNgYvh/0G7Un10B83X/s=;
        b=azpvAr7iTngAa0E0+OtXW8dO7Bvoq7m2d//38+gXYyCjQMAgVC1Isj+AfuBa+x1bDe
         JyUJe5tC1t6wdxecsZ+4inechEVPeidxAxmXZKJKEIra70heGaZgBr9bOWnvZZaPGMPz
         jRkJa6I8BJQ4H97+c/0atkk4xUjUqVGc5kkOe+y7MltlsI8iL1Oa/diaSK07NGwP/7X9
         v258j227wzgV0psxwzzxVWJ2WHLX2dS5PKfUXHrI0tdv0KG28o83MLvga3Y5Wx36JKlC
         nwelh8IRnincumhPy34DTuOsL3BPILRd7pg1v5rHGaRZ8wyHHP6SEp1xTxK1m64HaBgj
         dssw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462092; x=1798066892;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xNo/JCZzPC3jfsnEQDuowk8JNgYvh/0G7Un10B83X/s=;
        b=AKvAr2dR5/q0jxxaejYVD1dqa9h2s6iB1vpauu/LlO3HZLXDmHWUebuiTs6RaV3RZe
         s4xSX/GUdny1QVQliNs5Hke1wfJjZnEMIVM2WkhGnVlY+llk3M7G80I67fcPJhVNr7Zk
         zon5aYMmfgo0gZZKkJJFTl92ZpAw6Jh5f0AJmYVlKWFIBc4pOnEF4GpA2FSPLLZBuDzi
         URHGxzxhXA7XmqM2yWBH50tZmxN/gsYTbrAy7zvdnbu90K/VzVK5h7jbeN88x8ul11C7
         5lA0j+2XD+UggDd8jWr/B7Ag+HiYNbOSPEzL+YOBHFnpL39ncV20WgvP366PsmFZ4aY0
         fEXA==
X-Forwarded-Encrypted: i=1; AL+hErH56gBb/p+gmWp5Gm30o/KE7ygRSCKy6l5mox9IltCxSXhoh8v9zxAP0VsV6B6VmSeFoyU1M7wEJ65GoIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uENJf99WPvitCqZDUIhKHgKuVGdpy7qdBLl/WAWilB01mrd4kOH
	BUq8xFgR0BcaQoKq9vWNW5Ml0MP/hTfVxHD070fEZLeHpfc2GTowZwsQGSCNTRtfg0L2Wf46KDl
	3ByDMEuqx+MX+/KzyFdU0uc6FFkv5dk0=
X-Gm-Gg: AZFdTZfGhIPJVDUfSvtqfEWLWDeQgSvzHd6oju0mp91YwMR6qYbbM+TfM/lQVPG00Mk
	A57OO3AS61bWr7i1gf/U36t/9IhOFHvlpzRHTOxxivUc0W2m6bzf3N397x8AZhP7JxYm0F3gjQP
	vRZh2BtFvqX/70iwpL6VB3enWFk3Kwf18Izep0n8+pxBtyNsxrb9w3F9Uv6DExHfck4uOW2KQVC
	YmwxYiq0bxiIkJnG6yFpcsZLFc9M/Z1U3Jcsrje92EuFXclLEjXMl6g4E/mx57eeeSDwiBsXLsO
	h1BUSmhrIZv/ICjgw11WLA7PBpaQoX8O4xvzwKRJqvu1tged81S31PYTFkZXD1iBvHHfNuRXzdH
	GRPeEvMU9AnaXMP7UCKOBakQSPJacNe7JoqSpnSS/kjqaIhEPReNcnURu8UZzahtwOtgD5ByNpz
	mTXGz8VhrEGjPy/rXW3vcpQ41CdpWvB73QEsU8EpgAVG5biLcE/lWt1buVGRV7t55Li2TXcU4Ka
	yL0PYnAwXBQ1mKRNpmmuQg=
X-Received: by 2002:a05:6122:d25:b0:5f0:3c86:b775 with SMTP id
 71dfb90a1353d-5f1adcebf64mr1776487e0c.19.1797462091886; Wed, 16 Dec 2026
 15:01:31 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmrhYEc0Rc3ciPg@mail.gmail.com>
 <ayEVwgQM3XPN3Sjg@wunner.de> <CABz-JeGvsrr6Xc8jopGY7Y9SZMxOLCyEGV8_4em0fY=_BHt6DA@mail.gmail.com>
 <ayJeVmuwQG-tTAuy@wunner.de>
In-Reply-To: <ayJeVmuwQG-tTAuy@wunner.de>
From: =?UTF-8?Q?=C3=98rjan_K=2E_Albriktsen?= <orjan.albriktsen@gmail.com>
Date: Thu, 17 Dec 2026 00:01:20 +0100
X-Gm-Features: Aa3M54oCmeK1VbLy8XrfU5G7ehPKfsiqtkvEfTLUjdteZHFO73mMwBWkNry40yE
Message-ID: <CABz-JeHj5eQYEpBxy7C=dc1MePBZyTbCz+DVSE_L0nGHTPQyvQ@mail.gmail.com>
Subject: Re: [BUG] X.509: Subject Key Identifier parsing assumes short-form
 DER length
To: Lukas Wunner <lukas@wunner.de>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	dhowells@redhat.com, ignat@linux.win
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lukas,

I am happy to confirm that the corrected patch resolves the issue in
the QEMU/KVM test environment, using the keyctl method you suggested.

Both kernels were built from the same verified Fedora 7.3.8 source
package, using the same base kernel configuration.

Unpatched kernel:

7.3.8-feil006-baseline
add_key: Bad message
Exit status: 1

Patched kernel, including your confirmed pointer arithmetic correction:

7.3.8-feil006-patched
464829890
Exit status: 0

The same original Lenovo Certificate_N9 DER file was used in both
tests, with SHA-256:

e5aad800ace45a7278b2497e0eeb354aeff190c27a579bac365a87d6094c29bc

Both kernels booted successfully. No changes were made to the
production kernel, Secure Boot, kernel lockdown or UEFI configuration.

The corrected patch has therefore been successfully tested against the
original certificate. Physical UEFI boot testing remains outstanding.

Tested-by: =C3=98rjan K. Albriktsen orjan.albriktsen@gmail.com

Thank you very much for your help and for preparing the fix!

Kind regards,
=C3=98rjan

ons. 16. des. 2026 kl. 10:48 skrev Lukas Wunner <lukas@wunner.de>:
>
> On Wed, Dec 16, 2026 at 10:31:37AM +0100, =C3=98rjan K. Albriktsen wrote:
> > Before testing, I noticed the following line in asn1_decode_length():
> >
> >     memcpy(&longform + sizeof(longform) - *llen, data + 2, *llen);
> >
> > Since longform is a u32, would the pointer arithmetic here operate in
> > units of sizeof(u32) rather than bytes?
>
> You're absolutely right, this should rather be:
>
>         memcpy((u8 *)&longform + sizeof(longform) - *llen, data + 2, *lle=
n);
>
> Thanks,
>
> Lukas
