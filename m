Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798451285;
	b=vTpnmXa42Z+HpUE1x5WGNjmqHTrG8SwSNMSeflEy2geABmvx0X3IFoKSIL9JaLdi+Wt/
	 10UePeX7PRth5atweTLMQpA5zfdAPlQst9P5TOi7S+mbVJ02xDpUj73vU54YSxGwaEFQp
	 AFqfEnSYKNj1YvYlWItUjkJk0ife9Upj2ufKRJbG+IUGkUuZXM221s/Cx/ikMvigyDiP4
	 Md5bOZBTf4Lx/+YgtasH2tjgERhhAO6QXH2i3+MRzb8hS0Kzf1DLT0DZ/HOqqmXGuS2Li
	 mIIaq8ISCn2GbW3wr36Dw+s1mdwJOuoQgubCApwysPBP/to8VYX4b8cjqo6fOyVViqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=HKPfAOU3kJhG2QVW7z/QU3pQFWjo4rUIHXg2NwP4gXc=;
	b=o2unZc+oWwLsiOt1gCmNp3RxMKXtUsPM2rl07iYgAE1laEqFfm5Vzxdj7RbBkJJEVkdC
	 PDtM+0c01QnezcYPAbrzyYRHeP4YslLRrC8E23/T9BnfwfJ+VrfTfl3Z6CkOak3Lt/gj4
	 psJm+ul1AClIpvB3En9/DNu9l+WpbLI86EvOD4NrtmP7THz4hciiXhpK3b0D49XA6UWhz
	 N+enFJTq5LaMGJUN9a1gyNpsZK7uH/YuXbEqanJs5xCod2YsP89cX8k6j2iVhvlJTljFU
	 1SZ6mEOa02M965SxU68Jzf0XUuOVr4DePjO0BuEZPHgBYmU2lB4WwKHjkmxspmkHW+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVlLSgBE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.75
Received: from mail-wr2-f11.google.com (mail-wr2-f11.google.com [74.125.225.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E2C606A682
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 09:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E2C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVlLSgBE
Received: by mail-wr2-f11.google.com with SMTP id ffacd0b85a97d-4a4afca056bso2174763f8f.0
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 01:48:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798451283; cv=none;
        d=google.com; s=arc-20260327;
        b=YRdKUPUVNWp+zVwF3tCsrWe91n4r6VriWNAUdVXhBBcK3YDkSkg8ghpxf9iELoVdVG
         x9kBJDMss3nXjJzogK7JCPxenjOWg5/VNhohsLlPIm8XwRCafdCfiXAgC5YXMxikLpPO
         9z0aRo2N4FcK4oVrPWoqq6IkGt15flYA6IUTKTyr+NsmQxKM7deb7z94aC2Q90Nl8V+3
         oP2crQCl86G0AqEfplJBQK/z7qt7rQNCUp2zZ6jNpIBK6P0s8O3PUZkqcK6U1pS49KYP
         7ri9IIMuX1faId4OFWwdNML0kojzHcJm66BJF920JeInWUXkPFO0+RXiEnGAC2YfwwU3
         KoQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:from:dkim-signature;
        bh=HKPfAOU3kJhG2QVW7z/QU3pQFWjo4rUIHXg2NwP4gXc=;
        fh=SfPNEZ4RU+YAphfFeHZgf8FTbbdUXQSVS4TqTEqTA6Y=;
        b=HyJsGcgjDBWTYHsmuwYKOGSuwnRTUYiemoj/p5GrtyOOtn0EFbegN+o03CYRVPnEOV
         Bfr1b0Vj5aIenHuKbiaHmeZ0P9vGhfceABae62VwsUvP/W47G21M50jhWA6kv0pmSlWD
         /3g3hlYCc3TcW5TAhnA2Q3z3b1BmYm3ElYXcBjiQJrp4NVDH6Q93DeC0+8J9KM1L5HE/
         GzeL+Mym+/gBfWo78hzofckHBhLwFoC6MTfyjkMH4uJNzsGV2ozXEriNKfE+DewPZeSL
         +as9X00/SOhMqReqqBn2TMzeg3jfODgz8Ia+XLNT5HtsW4KzwRMckP1Jz0gUQaj+PbjJ
         HB+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798451283; x=1799056083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HKPfAOU3kJhG2QVW7z/QU3pQFWjo4rUIHXg2NwP4gXc=;
        b=MVlLSgBE7VTIH+Jn7h14LUZC8SjmmlYa31Jiz7GX7wuF839OkCvoaxQYKpfsHlheAE
         bJsClaiI8bvq4vyfLuvUhNEyLfmXfPX2WiHf0JpP9OyB1JTMRXmXxnYtoKIiM51GmcnR
         AcK0WhTI6PcQahgA+rztmXdzg7P0MpwTvTiODOIbBdKQl6Klia1oiIS1QDlIInvx11Tg
         XfTwdiXo0/6RaCptMtdEykNfiTU/LwcJIo3lDTa4Z9IL7u5J8939Rkv2wJh4c3ggyjf3
         hajTZps+ca+4+rvAT7Yqlwg678ct2xEzerbeSRkfTrxq4J0PIzC5AuVbKayPFWn0W836
         YB1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451283; x=1799056083;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HKPfAOU3kJhG2QVW7z/QU3pQFWjo4rUIHXg2NwP4gXc=;
        b=paYsuI875k63I0gVh8rpghQg1scux5izI8w94Uk2eDtWSSNOB3s9p4smbCSLUttong
         NnsG/WObclQTb+3Fu5zubOYkKhO4t4hT8kovaKbuyq6Tkk5brEPj8bEBnvkBYINbU+4E
         BXbjzGzO6zIu8U1qfxHTac2J1oZokrjLlGDMUbx7MmrF5wTE40hoeQEslBmOwFu9YvDU
         yQmYBYQIS7VwsLfTW3U0OOzbtXEZoO9hDzmPXEYtPaXzfB26wgzhgapkC7X/9KdJ7RPv
         3gfAQ4cylpqy86qMa1j/HV4UKz6GyulJ0Duy9PEcjH2sWTTw5bhwKxAVocODcR2HcNWj
         DWsQ==
X-Forwarded-Encrypted: i=1; AL+hErFatDb9iQ1eDz+xj1Z8FoBQ/YWDyjGlYZNuQ07E9GM6cMBS+Q7UPgWszSM2Vez1ReEbgySa4GezPkCryNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8GssEPI1UfMEdl40Gx08iDdtZ6GskrI6vc5BnPiAmNSx4sIR2
	nBoOvZw9QQr6zzRaunDlpzQYe8tpJyezEXtAYQCKTI9M7aARJJvjZq5595p0r95pJfTVfrlFoxa
	b/wt458wBkZdJjdsfreU7TIHULLxg5FTWWUv72mg=
X-Gm-Gg: AZFdTZdrUmIzjpwC9Uqdowjh4oSXRqrhkiHvAjbQcCZEXbojRx4QlijHNTJ12Sx4d+h
	pItRy10jRudrZhvJ++O9Qp9f3ugG6Suuui7VyfaswOSZ13+RIEPJjXyQO5ewNbf1UIxKbxKxW3I
	7PR6p0LxG2UhhxGnIHiggg1L7tpYWVKgT2mkeTQkwJkB0P0803K9nRzglqZ4mwbvCq3FCSBvO/W
	VxFWDxr1kZh1XAUAZ+7xiA8FDlyXjLiVVRbWthYW4/OeesoJPc/67ewcY6RBIl0SH2tFztpVnKt
	sEWadW5j+zuaiLD+FRtFxtHUhHMQ6+HZeLoNVz0E6HwTUGfU+xEXTyNH6MoaP+FrcwTRIPuT3sv
	D0VQmDPZsq7y3c6ybO6CvJlwpm/IU6TJg4iracUM0ZKXIWGCCAySfRG3wAl4Oi4H2Zo9ms86CBA
	co8Go+Mj7WVqqMWQ==
X-Received: by 2002:a05:6000:420c:b0:4ef:f467:901d with SMTP id
 ffacd0b85a97d-4f00e1d5d63mr29028753f8f.53.1798451283418; Mon, 28 Dec 2026
 01:48:03 -0800 (PST)
Received: from 410555476276 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:48:02 -0500
From: sakuyaizayoi979@gmail.com
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:48:02 -0500
X-Gm-Features: Aa3M54oKJrJ_CSEjWNFllTqbciKP_QTTHEgjil5Co8vVWjQb_qPPty5R29t4lyo
Message-ID: <CABp393p63YcuY7AVN0_rdDfr-6ZyaJbWV4Kwz=0SCkhT1-MCJA@mail.gmail.com>
Subject: [BUG] X.509: pre-2050 GeneralizedTime breaks import of Certum CA 2
To: dhowells@redhat.com, lukas@wunner.de, ignat@linux.win
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

The asymmetric-key parser rejects the public Certum Trusted Network CA 2
with EBADMSG while parsing its validity dates. It encodes both dates as
GeneralizedTime: 20111006083956Z and 20461006083956Z. The certificate is in
Mozilla NSS's trust store. Its SHA-256 fingerprint is:

  B6:76:F2:ED:DA:E8:77:5C:D3:6C:B0:F6:3C:D1:D4:60:
  39:61:F4:9E:62:65:BA:01:3A:2F:03:07:B6:D0:B8:04

Reproduced without Wi-Fi or privileges on Arch Linux x86_64,
7.3.11-zen1-2-zen, with keyutils 1.6.3 and OpenSSL 4.1.1:

  p=3D/etc/ssl/certs/Certum_Trusted_Network_CA_2.pem
  openssl x509 -in "$p" -outform DER |
    keyctl session - keyctl padd asymmetric certum-compat-check @s

Actual: add_key: Bad message (EBADMSG).
The same command succeeds with Certum_Trusted_Network_CA.pem (no _2),
which uses UTCTime. OpenSSL verifies the self-signature of both with
`openssl verify -check_ss_sig -CAfile "$p" "$p"` using each file in turn.

Linus's v7.4 and linux-next next-20261221 both still have the explicit
1950=E2=80=932049 rejection in x509_decode_time(), checked in source only:
https://github.com/torvalds/linux/blob/v7.4/crypto/asymmetric_keys/x509_cer=
t_parser.c#L697-L715

RFC 5280 section 4.1.2.5 requires issuers to use UTCTime through 2049
(the CA's encoding does not meet that requirement). It also says that
conforming applications must be able to process validity dates encoded
as either UTCTime or GeneralizedTime. Would accepting this encoding on
import, while still enforcing all date and signature checks, be
appropriate for the kernel parser?

Impact: ELL 0.83 tries to import the trust bundle into a kernel keyring
on one of its PEAP certificate verification paths. Failure to import
this unrelated root then aborts the entire trust-bundle verification.
An offline test with the NSS 3.134 anchors reproduced the bundle failure;
removing only CA 2 from the test bundle made the same chain pass. No
network profile or trust store needs to be changed to reproduce add_key.
