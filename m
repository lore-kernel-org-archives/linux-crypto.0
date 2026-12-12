Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797069088;
	b=2jnaC+vkM868057hWH8X6srzEzHOBxsX43FRYXH0Sf/imwJC2lm5ni+6o7fS6dMIaS54
	 HJXyoVvddcYMKFOOJeRW/9+zx2+dgEf1SV75937rg3n7wbypn4jRRkC+8q+fsunvhnti3
	 S0f59hTsDFr56oj+C9jeu1PLdIS2mpkwGurU3BwqUIX1nNFZDoBORvSg1qbCpyVLv6Stn
	 O4aXu5Euz+kmmmGWfwYtc9LPqjvxkY35sCKUoa/uIUQnIVafgGNS77t0DZyGUsDS8G+nt
	 WRLkYQns0NDhK4gHtqmfXaIFSaYEm5UfQZ9PC87CmsErs78NwcWWX9Z4k670GOcn94g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
	b=0JBvoGYpLDD4dsd++7G82AtlKk9vVr9hTL/IJfGjPwg7NMyyiuA4Fn2FiacVgWS5IEg4
	 c2/qvbyopYclXEqNAxtmnUGt78gwx1Z50JYLQlM/YTdvkh4KGUHYwGU19xtaduAz4/dov
	 tzhzn6redTIqhWRf3lxG/KFUkv0y4p1paOCPV1jhq7yDUwSLK4X0F7uwX7IKjjCJT/a8j
	 YVFupj758t86I9Lug+rUKVQ0VuVT8jemuoZTXj5nB9+wkW5DwM7B2vBnpUL1tDgya/w7m
	 wTPj9ed00dyt9WTMGICW3jQDyXBtY/OtaofBRc17ctRJSvgJ5S+h9aNGxLZ6zQBS+pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=p3RTVPXv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0185606A32D
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 09:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0185606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=p3RTVPXv
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67583c777abso1662237d50.1
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 01:51:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797069087; cv=none;
        d=google.com; s=arc-20260327;
        b=i37xIbI5pxqqrDliJj3OfBDsoC2bFx95jAzl1lrppkCtjdn6IFVYvgxynZH24uVRU7
         UwKzuO4E48rnB2i/GT9osM8nPWsetxfAS/76JPdHQCklHkEh2z6dN6Oy03PFOp3ASo14
         bTgLdSYJ0HMWhpVgLB18sZFzUTeO/0notm4dQNTur9ZGT5ozsV/K9T/1xnbK+FVD6zsc
         rSm3c4Z99bwQr+G3hmRiK9rYWq5kxt5mmxrprd7f+6hVsrAYuM7inPUALVKrL6OTmn4L
         MgehZ5re5iFqMe9drmBoECMKDR0Hvn7qTfhsXYDzPivUxey7vrPtMIRPHC0JR2s8o+xl
         1ZFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        fh=k2KkuNQseSzpCskltrsIqG40g2pSRfbZjtDNyafhOwI=;
        b=UrngPNn/T6QWZm+WjxxBCBFvxjDXpTJJ8XrTCrAo/yzmPS4ExSJdw+GJqj+A424DaQ
         w4F5lmmteOcv0rs1YA6esjAjhhAbQry1YDXIsjtsTVrwTlkJMK5rXUCTGPBJdaP01gnc
         EouKDcEG6zJAuUFgAIoHqNUj+FYeMY4WEitIBHx4o6iCrvuwt7k82V3R3LIBeY1ZyQ27
         dp0/nmg7VI2oTHv/Hn/sc6jBKuqdhAJnWmyxh45YNH/GsxSYF1Sl1uSQIkZdPh/Q+BX/
         Llq7vdDjxQV+ad2OHsjLUs4Ax2xD5KcjUd9YcLChmRV9Km+wSty404nUA+3GkOQmsKkF
         LxmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1797069087; x=1797673887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        b=p3RTVPXvyXn/4j7alxh4PsNUAFOQTXhPlw3LWpUrN0ZrlGK5wyqWMNJcF3hYwFITQC
         5z81V3vrSnQrx/209k0L57LldaHjfVyke5dIRjgAQnaxW7dTyXyA8dk1Y2J2DrytBB77
         BSDv4X4wyDus9rzvE1ED+4PNsba+BmODWpGvqm+orohcWfQEYHXO/nDiBIxsk4+novwg
         SL0IMmE4r/QskwDaeyOonkfFef5SbvJuU+7Otd2zHoH6kn+OhZxz2Kv/iyux10EjRih4
         W7rhCD7QBGvK+hApYAMkHTwARWfDhnz1U/dgo40yuw/uF4PHKyCAlvtcXoSrIWkK6AXi
         EGHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069087; x=1797673887;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        b=rMxBq3+hOi/knM22QJ+9Bgj+4Ye10TzIjDxbDI4Ch/9LetkI2IpvVtpfsoRMqTMKur
         hfBxKxj01U8u6JpHkod+lnBlRzVJ4+qwXIYYIaIXpmxMWIie7O7PRlhi/81OW5SG7L32
         SYGE4GYSjsUxHB4QbLM+BQ9Kcz2mLwF5ZorOO9+hlIX/f4PQGM1BIuBXKc/FAVOt5oeL
         VHkC4oxBoExYkG09QTg3RjO4LszMk9yBrrkcQTaEMwGW58QdfYp8zercnzOqJkaMQGRh
         n3pLDPWR1h5rL6KKYsnp53U7BVokHbpUlZK7h5PK9LVjgwYxjyf66git8DqRNGIZ3pVY
         BdVA==
X-Forwarded-Encrypted: i=1; AL+hErFsQAibXdjgGiVBRnXDAl2/cw1HY7MfB3GUykHv/2ODbJK2JyR81pytPD9ho66KsTZdbHB2GPzIxMGqByA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUsQP+cJ+cogCkxILaIiIrznZl2uvSo7QAeEBJbal/zwaIK6cA
	8eklR8ymOdECRFBCrVRrLix9vlc1wP2lorV+1q7hkGoDioRF65m8tHMqpcR0G7SdfXpjuWWddiU
	RtArxpsNn38ENgZAw7As5v+ha9K6B47lDpHkH/0iOOuE=
X-Gm-Gg: AZFdTZdK94amGV8xfXQlhu76u5uNc614foFBcZSiGkzXuAztc5tcwIvnT+ijQDB6Ss/
	xbys/9i2HS1ablVtmPzTfeyWlppi+pjd8SmXcVzivcOFIH3toJJbsaCKLM/itkwmOQTUkEv0/QW
	8dZTSZeCDICwIi+SDeqM4uXYtNbnQfRWuB/H/aUmWEA+mFhNtgJ3acDXpK5Lf9NQmk/BpWxC59F
	DZfSnn7bQzv+O0DKFziMjWI155O9YdJ70Mf4FK9qofIekwuHswQvPlwatsd3M8AEJiYpdHMjdud
	Gb1yrj5fFQCpBJBaTWPhtjf1hSTOkVf9xx5XRNXt6PvKee8Nxs/tNCR0ARvbNmVZ8hsjSzw3ror
	A7I2oj660DBSOEB1cc20CPQt5bGVPxFdRoCiJslwgJr6ngFTHzY191wAvOd4zBQhbfG9IMIWNY1
	jTIQSUU/FNRXIWrjdLPoq5i5xDUxz9lXmVO6NWGw==
X-Received: by 2002:a05:690e:1c1f:b0:680:2dbf:4f0 with SMTP id
 956f58d0204a3-6805eaab753mr698957d50.1.1797069086680; Sat, 12 Dec 2026
 01:51:26 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 04:51:26 -0500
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
Date: Sat, 12 Dec 2026 04:51:26 -0500
X-Gm-Features: Aa3M54pKtOGZTXCQEYVH8oUrQPM1sGJ1rzkeZr3pByhRTTLIIu0LoeGHFwXyRiM
Message-ID: <CADaX-_Z6G+kN27BXVMye82vaXn3RmrXe4KPt5jjnATa4ZtvPvA@mail.gmail.com>
Subject: [PATCH] ima: do not trust the digest size returned by pkcs7_get_digest()
To: zohar@linux.ibm.com, roberto.sassu@huawei.com, dmitry.kasatkin@gmail.com
Cc: dhowells@redhat.com, lukas@wunner.de, ignat@linux.win, ampr.mhd@gmail.com, 
	eric.snowberg@oracle.com, bmeneg@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

ima_collect_modsig() ignores the return value of pkcs7_get_digest() and
stores whatever size it reports.  For an ML-DSA signer with signed
attributes pkcs7_get_digest() returns the whole attribute set, whose
length comes from the file, and ima_eventdigest_init_common() then
copies it into a fixed 201-byte stack buffer when the template has the
'd-modsig' field.  The measurement is taken before the signature is
appraised, so no valid signature is needed.

Accept the digest only when the call succeeded and its size matches the
reported hash algorithm; otherwise leave the modsig without a digest,
as already happens when pkcs7_get_digest() fails.

Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever
digestion it wants itself")
Cc: stable@vger.kernel.org # v7.0+
Assisted-by: LLM
Signed-off-by: Gy=C3=B6rgy Bolyki <bolyki@bolyki.eu>
---
This bounds the digest IMA accepts from pkcs7_get_digest(), so the stack
overflow in ima_eventdigest_init_common() is closed on the IMA side
whatever pkcs7_get_digest() returns. It is meant to sit alongside the
messageDigest fix David is preparing for pkcs7, not replace it. Tested
under UML with KASAN on mainline 0fbf78feb38a: the reproducer from my
earlier report gives a stack-out-of-bounds in
ima_eventdigest_init_common() without it and nothing with this patch
alone applied.

Also, my reply of 10 Dec on this thread went out as HTML and was
rejected by the lists; it only reached Muhammad and David.

diff --git a/security/integrity/ima/ima_modsig.c
b/security/integrity/ima/ima_modsig.c
index 632c746fd..d8d8c1254 100644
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

 int ima_modsig_verify(struct key *keyring, const struct modsig *modsig)
