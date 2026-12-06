Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796518021;
	b=xOcaW5rfqF3HUPcD9GUJwvNTafdqvdKHh3rhyKfPyWNwFSCUUbyI+/GBx63WIY6A8SuE
	 OZZAjjCH4wut7JZxNw5X1gYqILXQFyYLQzUFC5SmbK+WFZGhPu9Hctf0KlXFP9Cl8DQUr
	 En3ZK4miSuvnTTCfogBp1oveIa0f4mHSOXnhO6VQfSKlknm8jaQwAPF6sFtnc0JAw8Zz6
	 ildNNLxX/IxD6HsNAqZ2qnNKwbIUSGQ+xPw3inrcV7YA45ymLH5AR2CyLG53crueBBhPf
	 f2IglWdrQQKx86K6+U2izSl8IKqzJbrgE2RXzZH9yiUoEA2Fy8lmwjD2Sr+FLVnUV0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5Sc/E0TrbdqIjNGPWsedWcDPZStbgrjZT5szI9Rmkho=;
	b=KqqGWo0kcMtjtPCfkMb+gW70+lOq6MGwYSKvj4QIZlmwC27lrO0nRXCeo3xLmSnyTOuG
	 +tzvDWJDj7AFrgrWx7rJeYUyHfogyC4vOOGw81XssumcxQOabzXD2OisP/uUJvlXROh6E
	 hooW9+sEjNGbIkf79R5TkO2uiENnZmgplADpYD6RIJGHmzxfO215THIjDsR8DLbDWFpZW
	 XGzUNZ4+JjuQrk+LP6lEdQrbePds7tR0XFm3VglmoT+05SrtECeGBKzVNrHm4eBu9isaL
	 x0/kDR5G32fotXF5PHm7M6R21oMIBn1uNXlvVk5nLBw/GmwQdUcm6S9xuyZH7DCrlIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=Q06W71Ta;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F1C606A32F
	for <linux-crypto@vger.kernel.org>; Sun,  6 Dec 2026 00:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F1C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=Q06W71Ta
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67db35e7953so1909187d50.0
        for <linux-crypto@vger.kernel.org>; Sat, 05 Dec 2026 16:47:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796518020; cv=none;
        d=google.com; s=arc-20260327;
        b=q4O1bbhOHbGkEJBsw9JqJ1/7Sl7dKNKQuBlCFuK5QOv1dKGin2a5AjDB57fJTDmBha
         QPq8qHzC5RqfzPzpGP+JRLwkPU1mZwCJZd/rQaiKvv2ufqO2goT1z6YN6sCxiqX2fSrp
         QWpNAdklxsldpK5JHuCVBL6E4BpJ3MQ+rfjSnriYS83+ucstLiOqTZHF1XWfyJEL7HoO
         U7bT/ghxStiDSqF/Ig2cViNqH4W+jQxvmsGJG6fKcAUHZfnx3WYMWVIMzpqZetkyX4pt
         O71Zz+UY2wKM38pnUmYHOgwH0hgapCXl0b/9pFAd2w7i94rZ6DsfGM5wH6bWB+FYKFde
         sZwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=5Sc/E0TrbdqIjNGPWsedWcDPZStbgrjZT5szI9Rmkho=;
        fh=h6nkxC9QDS+rBjelGfcgJCIDsIwZ+KSA/CAgb9ZAGms=;
        b=BS/5hgvj9nMtbUfmoy2m/uZwsb0g56sVhuzqO2GDNX3Z698eOjcvEEvWgHlYFZcyPZ
         ebPFsNDdzrn1LktuK2YyPgyhqxIe8f1g5sGeH5bVr5FBe/PLncixOWCkqoP91vkdAVkX
         oeJ5oggfetBHeXBGdDKud6HM6PfUHwPw9Mr/wpBEI+A/UVFbALh348j6bMNu1ClVKHtp
         mmhQeBoR2uBSmb0t7zW7dOHve2KjX6run698PzYoQY6yQGjd8tM2ysWipNmh/YqMFLyc
         ThvnEnBoEryFXGQsiXWNg9QoKIi2bxlcXQbmcslgNTdkzTSfvW1V5tHqjd741XuTjFIg
         wzKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1796518020; x=1797122820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Sc/E0TrbdqIjNGPWsedWcDPZStbgrjZT5szI9Rmkho=;
        b=Q06W71Tak2cPxuj0mZcTfmtvqm4HxIs+ufnhxHj6u35OaX0ldieFALQ1234RoL06Ev
         7Ti/oLQ6lms7af5KQ735w+tFrBx1GZ32DydnuRcVmNTfS4vUmO6PaSg6bysTly9Fz1Fc
         mUCXxx7F27aozmvaemtc3wiAP13hs1scuU0PfHHlaKLAOkPLrXqAN3DkP0EGiw5sKXWm
         KAsHlC/Lpej3cSrhzsnzw5DGWjGx/Zc4SlLiLP16Igq/vHtbPvZOXoziw7Bb4Jn9z6BQ
         PaPbV+/Q+68vmSRCN91+Ue5dKcbj8fB+BpxNhhzNbce8WclS1j3qgALTgR9JOe8g1mJ8
         sQgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518020; x=1797122820;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Sc/E0TrbdqIjNGPWsedWcDPZStbgrjZT5szI9Rmkho=;
        b=UqLHzRg8shvQeaNSm3qYVa/UKfzfNXjDZgnlXlXBWpn6P9MEzjW4TbgGDnP6SwZ0hx
         Dm5N1zjZgCkL7V7TYL9Ge/fZ6xizB7ds/RFnhkR9eHJz7KjqDkuUxPJUDRBV7puYPcPB
         abcO8eygI4fpBOHxkzTFOy7CVfzic99b+rKtzaefpDj+ZXfTzWWoyyXWt9iN5Ll4yBsY
         b3KZRztaTFN2dIk8VdL08uQDHul3FnqbzzcE4qSGJ5j8eYICOlH2Anc9EMgsN9kOVXYX
         eckfBwXU50N4r+QiIPbPB/fYKAfmDUOcAR7ofydiKYtdt1EwhzFw/CK8drPBqSaSiVJP
         BhBA==
X-Forwarded-Encrypted: i=1; AL+hErH3QRCLhkQI1hUioyIjcxNGs6H6CDaYKdwujh3y1ozZ/K/0TRrBZbQNxJwZDISRfAOq17rAx00Bbqo/C6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiwxQRv3D2DQ6GM4ARn3rV6HwDOsiog4LWXkYeJEOlnLNte5E1
	sr53hyybNjfWyOQHTLyN4bBgwRGy5TKT5t5iIlJykL0iEeBabAGFIO9+KVreSqpn4WTXKtqA/rs
	k62iEUhQd6JvsVoOxyl1rAgRd4F63SOsyO1y/z4W+VuQ=
X-Gm-Gg: AZFdTZcFZN/W+WkbrkUYofKPO2bRrNZURYXW2z7xji3afGux8cTxubJgISCUnqPOMt7
	OXMmW4ExRhB/p2KVdn8BoGL7GQjEVpLSV68vHWTFa4mL28IXXaCOtqGW4YAIJglA5s2X035X2SO
	N7koxAZ1HjW0+GJYwQqOVHYd1rOdByboZEj2N9JoHtdbmfQSOOmxeyvXvwsG9oJ+HIzIQkSRjrz
	R81vTRNW9MWQ84fpioz7B49FMfgggkaz1WmdCvtlURTf/a8JTYD5prkHeugeG5uHI827fq/1HQS
	3AdMRTQNwyN3NNa6xZyTikYfxp/6t/80rkJqFgu2OxQPTvDeeyFyPfkElVzJBt8w+VkK2q7u1EL
	qyoIynnX5MDJ9cegq9wEacsSJgfwOZCFz17n/qcDG2030RcXNx3U8rN1yBj1B9nZSVVaISUEt9i
	zunQwRh2+88rhOWDkD
X-Received: by 2002:a05:690e:a47:b0:67d:ab75:a921 with SMTP id
 956f58d0204a3-67f6ec7b2e7mr2623593d50.34.1796518019821; Sat, 05 Dec 2026
 16:46:59 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 16:46:59 -0800
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261106200423.37769-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 16:46:59 -0800
X-Gm-Features: Aa3M54qeGJmRGC_N2ElAygu9XNKl-q26pS9r5tdZI0p_oi2BgDblRjspBeUT6BA
Message-ID: <CADaX-_YCryTykEXffhL7oN7OGN2KfzpapuqvPBRQrscyFzUHww@mail.gmail.com>
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms
 in pkcs7_get_digest()
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
	Ignat Korchagin <ignat@linux.win>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Cc: Muhammad Mahdi Amirpour <ampr.mhd@gmail.com>, Bruno Meneguele <bmeneg@redhat.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, keyrings@vger.kernel.org, 
	linux-integrity@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

The bug this patch fixes is a kernel stack overflow, not only a wrong
digest, so I would like to see it merged and sent to stable soon.

With signed attributes and an ML-DSA signer, pkcs7_get_digest() returns
the whole attribute set and its length. IMA copies that into a 201-byte
stack buffer in ima_eventdigest_init_common(). The length comes from
the file, and no key is needed because the measurement is taken before
the signature is checked. I reproduced it on v7.3.7 and on mainline
0fbf78feb38a (7.4-rc5). With v2 applied the overflow is gone on both.

I also have an IMA-side bound, below. A reproducer is available to
maintainers on request.

Details
-------

Affected: v7.0 and later (f3eccecd782d "pkcs7: Allow the signing algo to
do whatever digestion it wants itself"). Tested: v7.3.7 and
0fbf78feb38a (7.4-rc5), ARCH=3Dum, GCC 13.3, KASAN. Not affected: 6.18 and =
older.

Path: finit_module() or kexec_file_load() of a file with an appended
PKCS#7 signature -> ima_read_modsig() -> ima_collect_modsig() ->
pkcs7_get_digest() -> pkcs7_digest(), which for algo_takes_data with
authattrs sets sig->m_size =3D sinfo->authattrs_len
(crypto/asymmetric_keys/pkcs7_verify.c:118). m_free is true, so
pkcs7_get_digest() returns it. ima_collect_modsig() stores the size
unchecked (security/integrity/ima/ima_modsig.c:115) and
ima_eventdigest_init_common() does

	memcpy(buffer + offset, digest, digestsize);

into u8 buffer[201] (security/integrity/ima/ima_template_lib.c:322).
Unknown attribute types are accepted, so the set can be any length.

Needs: CONFIG_IMA_APPRAISE_MODSIG=3Dy, an appraise rule with
appraise_type=3Dimasig|modsig and a measure rule with a d-modsig template
for the same hook, for example "ima_policy=3Dtcb|secure_boot
ima_template=3Dima-modsig" on the command line (the module path is what I
ran). The powerpc secure and trusted boot arch policy has the same pair
for KEXEC_KERNEL_CHECK, and for MODULE_CHECK when CONFIG_MODULE_SIG is
off; I have not run powerpc. The caller needs CAP_SYS_MODULE or
CAP_SYS_BOOT, so this only crosses a boundary where IMA appraisal or
lockdown is what stops root from running its own kernel code.

KASAN (0fbf78feb38a (7.4-rc5), 702 bytes of signed attributes):

  BUG: KASAN: stack-out-of-bounds in ima_eventdigest_init_common+0x1c2/0x25=
b
  Write of size 702 at addr 00000000610af408 by task init/1
   ima_eventdigest_init_common+0x1c2/0x25b
   ima_eventdigest_modsig_init+0x126/0x151
   ima_alloc_init_template+0x1fb/0x298
   ima_store_measurement+0x169/0x22c
   ima_post_read_file+0x179/0x19b
  [48, 249) 'buffer'

Not tested: a non-UML x86_64 or a powerpc kernel, kexec_file_load(),
and builds with FORTIFY_SOURCE or a stack protector.

Proposed follow-up (can be sent as a proper patch)
--------------------------------------------------

ima: do not trust the digest size returned by pkcs7_get_digest()

--- a/security/integrity/ima/ima_modsig.c
+++ b/security/integrity/ima/ima_modsig.c
@@ -114,6 +114,19 @@ void ima_collect_modsig(struct modsig *modsig,
const void *buf, loff_t size)
 	/* Ask the PKCS7 code to calculate the file hash. */
 	rc =3D pkcs7_get_digest(modsig->pkcs7_msg, &modsig->digest,
 			      &modsig->digest_size, &modsig->hash_algo);
+
+	/*
+	 * The 'd-modsig' template field and the blacklist check expect a real
+	 * digest.  Do not trust the size reported by the PKCS#7 code: drop
+	 * anything that is not exactly one digest of the reported algorithm.
+	 */
+	if (rc || modsig->hash_algo >=3D HASH_ALGO__LAST ||
+	    modsig->digest_size !=3D hash_digest_size[modsig->hash_algo]) {
+		pr_notice_once("modsig digest unavailable or malformed\n");
+		modsig->digest =3D NULL;
+		modsig->digest_size =3D 0;
+		modsig->hash_algo =3D HASH_ALGO__LAST;
+	}
 }

This closes the overflow on its own and keeps IMA safe whatever
pkcs7_get_digest() returns in future, including after Bruno's RFC.

Found with the help of Mythos 5.2 (AI-assisted code analysis); every
claim, the PoC and the patch were verified by hand on real builds.

Gy=C3=B6rgy Bolyki, Magrathean UK Ltd
