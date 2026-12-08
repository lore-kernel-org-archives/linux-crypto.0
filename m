Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796757113;
	b=ETkbV35jTpV+kxKUpm5B39uRbQtSJn4K8VugIhJ3UNZrDfUxEYjxCNHzV5Xa6O0ysxr1
	 EdTEZXNJaUOQIw7P48R+PBlF6PwEF4i9lOCSeuC8QitpFI727Sn1jJY9xFB15M/8VG3vE
	 VCqYJ5VVePUackdU1FW8Vj2kAPR6g+3fx90M2EIOlsNzyo26WUXS9ciGTNYdrqgkhKbVP
	 zZG+TNg62gNPyav53kKAf+pmzy7kVQ3LnGzSsz+Vu8Nmfw4wYRiY8wTcTfvcQt21CZQOd
	 s1o5BLTLX4VBRHuscQU/qUao3s77ASq/OpQYr4xt/sRRsbsmsTA/NiKLo1aPSqREDgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=w5pH9WkZTTCNk2LVjRWLBRUtcJsFrUkv4PzbIi3z3qw=;
	b=NSbTw/s9ngfdX/Yu+86Vzu+VEUMQTaOkPmohIU0l1zf6qtJSkbyM52qgq3Sy+uQtyb/G
	 aLB3iQ34HZ25uYwShY/h35BlWcoqN+mUNMNFFBjY5SAayrJ/ekC148hhSN2rpKsnO1FJ5
	 vqYHW+RSTKsaA56JayrHHIgKq1UDXTyFYJsYWtFhF+4mOxXweekmkO1TsPQdovGiOcyFE
	 ADV5JQgwkxKLrO/2dsClnL5YpeY6QZIdK1ZDWSXtqNEOeot86dy4UZ5cSBpqYzlgX0FLJ
	 3cUKXMupyVfIdlgJdZgn8VeAzlc27wbvuqDydrBFLc+orhw/bcgJfJghxpkkPpHWwWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBhK59ty;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4D1606A32D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 19:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4D1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBhK59ty
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-98301b325c4so27365241.1
        for <linux-crypto@vger.kernel.org>; Tue, 08 Dec 2026 11:11:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796757111; cv=none;
        d=google.com; s=arc-20260327;
        b=pQUwDrOwsb/A4i9o1dfnOCbXJN7iTfl9LektEaBbK1dEacDWakWot3muKhJGjxtQ94
         CRbwU8EzhUHphrPV8wA57WzSiNm9Zf+yn9tSKq0DSzkTAc22LPBb+TmJzgh3Qb3OqrF2
         ddjLDKpjryJOt1R8zY9KvXgHwZYkZSpOWSZgUJFOpOpVyO8nGZDUfaAxgJZLZXxuUyGu
         ilaFjKvFgzob7M1qaWODYJoGgaBDMIB+OOq1fNbvSGd2AUI4NyeiN9KcfsRA5fgu9/KO
         el3l8WAWkAR7RLG+HI7s6hwDxTgm3xLqKrnY5StKTykGZ3hgXHQ8+xkILgM8w9rn8YVa
         dKlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=w5pH9WkZTTCNk2LVjRWLBRUtcJsFrUkv4PzbIi3z3qw=;
        fh=+7Vxyt/67l+70hf5NKrKBs7JrUaHh93Nhsxhex0B8sQ=;
        b=ZsAWObyhJEHloo1YQR3cBK1lyaC3H0cWJVDNXDpUGU+yBXqh35fK+Xid4nvZqYRFa/
         1meV4vfPYNR1Y6ojuxN8kkisx9Kmjy6nIcoGY7629woyRK7BsF1e+96H9kJvn1C8xY2G
         rsah+4tDdIHPbbuW6OFNFUiTMLOizTaMq/dYBEUJZiia+AeW8eAowMqUB/6mIZjTDBqv
         is8PqCY7IVF6wN0xvCdXOeh39FDRCs1OygRwqcF2wR94g2h2IabTOwaJBgmllEvOQYjh
         aqO9fcdl7BT5O3LvWbhsCkmluW5A+eHUheHBneIfURNc1NQZgh8fK3J3krfyGFyc6oPB
         9I9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757111; x=1797361911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w5pH9WkZTTCNk2LVjRWLBRUtcJsFrUkv4PzbIi3z3qw=;
        b=tBhK59ty8Ftyy7yCcsCDah3Kvk2NCEKW6PjrvLGuSF5xE82qKtq/PcR3xyHEm29aQ7
         cyDHKJUIHVpC90BDVPPI+BsY6wWTUSvY/k/55O9J4Few9rhsBuk1Y5OW+JCNTR24XFGa
         6tzZ7MFoT5nrC8Ls/YbqewSc8ipiy07JAp7WgXo1BEBb8HqKPweWXkA6+80Jw4p+TB/2
         N3rvvIovV0UDPP4OWWgqme6pDOsaUyRaZcuUCpZZEHomEd1FPlXpK9eDZpEeug9hSCxo
         jWuqPsN5URSPpup6QZQL12aEtIBSU3CNISKLIjw8RrRtw76P3UXCz3jp2JzuB8rNkqFh
         9zZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757111; x=1797361911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w5pH9WkZTTCNk2LVjRWLBRUtcJsFrUkv4PzbIi3z3qw=;
        b=CkNswr8b0PXGVTyNGGlYefzQtpdai7HKme6/fMEr7PYjRjyTcK8LDM3FAL9befxfFb
         24FaFXlqfBVUaxqyctLhnN/Vt33Rl7+n/n38Guscfrz0gwYT84bY4/xf7yeCro1UVJXT
         9bhYyLdv8fddaab5/DAlHToTSe6zKIISDuPK6BA5b9TOFDOlqgQnqtEqHgUO4BZ4MLKl
         hh9eBQz4JaBPS0BCIlwnK+DxAK6fsH2AD6zoM2ldRGpplMdKSUq/mn9L+NgzVod4AyI1
         i0wdUQmmjCl7WJk7Oiyt4zzM2CjCpFjAn72D+iXgzjT8m0xHwxDw0/J1pZfeDd8zgvma
         OpYQ==
X-Forwarded-Encrypted: i=1; AL+hErHA0WdV0ijuTeDeH/4LKTTZLXRpiJ8xIM40KtcGs3GJIUY0z0GKMcicFEeSJcDZXZyeB4HSx2Z5z3OCFyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXvwSkdjQrM8s9ghVVHQ2Ze7Bu9o49IXk4k5/qABqc6q+PBftC
	vBKikKpzfKgAAq74g/5vCFzJhbmxoVzk7DZEWp76nYKJGViZfJsAvZN4CT2360Xc14h1RzhLyTs
	r0v/cwAYlg2WeXrNnh0Z+OpuyXABtOLo=
X-Gm-Gg: AZFdTZcyK9HtdLgWWVmkTdy9VI3vu5q1+tSxTOYcyTbt81bU516XHmxDrYeigViuMBo
	TzFfPXAsqi68uA2NTWJ5UDNsD6acZjXhvJdCIZVQkmp3GSFiArSLhdv9OI0f+shssjSVFNTJyK/
	iX4PjtknMijPt9msHRPZHIow2dp1XyIE+C19NfY51o/9zXXq/1LFjHuArJic11ctJZ/Y2g6Hf+B
	gq4q4fqWXZKMQlHZt/9O6gPJQrAgOQ7/CyapIQEBloaln5tI7WhD1J2fFoZ/x652cgkFG3UBuUJ
	ziiiOtALAWPOZLdk7aJGuGN06v0nhrIpXGJEMgST3vg4DRkG8smQTx7KTPouvIL4AWHT+sWHKXC
	s8oG7AeyNQcCZYck9XbdS94ps/iaBGMe7PAZ34ZFur6+p20hPocc8BFMiNKC3GYHHz8u76+ME
X-Received: by 2002:a05:6102:a247:b0:7db:e27:8a72 with SMTP id
 ada2fe7eead31-7db48ae3f85mr126506137.1.1796757111388; Tue, 08 Dec 2026
 11:11:51 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?=C3=98rjan_K=2E_Albriktsen?= <orjan.albriktsen@gmail.com>
Date: Tue, 8 Dec 2026 20:11:40 +0100
X-Gm-Features: Aa3M54qwh__lcnervNkwq405lYVHojmcNaQDOlCsnOpgl1XlozLSnw-4X3qI3-0
Message-ID: <CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmrhYEc0Rc3ciPg@mail.gmail.com>
Subject: [BUG] X.509: Subject Key Identifier parsing assumes short-form DER length
To: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org
Cc: dhowells@redhat.com, lukas@wunner.de, ignat@linux.win
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I am investigating a possible X.509 interoperability issue in the
Linux kernel's Subject Key Identifier (SKID) parser.

Observed behaviour

On a Lenovo Yoga Pro 7 14IMH9 (83E2), running Fedora Kinoite 45 with
kernel 7.3.8-300.fc45.x86_64, the following messages appear during
boot:

integrity: Loading X.509 certificate: UEFI:db
integrity: Problem loading X.509 certificate -74
System information:

BIOS: N9CN35WW (2026-06-25)

Secure Boot: enabled

Kernel lockdown: integrity

The active UEFI db contains an X.509 certificate with the following propert=
ies:

Subject: CN=3DCertificate_N9

Issuer: CN=3DLenovoTrustHSM

DER certificate size: 1061 bytes

SHA-256:
e5aad800ace45a7278b2497e0eeb354aeff190c27a579bac365a87d6094c29bc

Its non-critical SKID contains 294 bytes, identical to its DER-encoded
SubjectPublicKeyInfo.

The inner OCTET STRING starts with:

04 82 01 26
followed by the 294-byte value.

Source code investigation

In crypto/asymmetric_keys/x509_cert_parser.c, x509_process_extension()
contains the following SKID length check:

if (v[0] !=3D ASN1_OTS || v[1] !=3D vlen - 2)
    return -EBADMSG;

v +=3D 2;
vlen -=3D 2;
For the actual certificate bytes:

v[1]     =3D 0x82 =3D 130
vlen     =3D 298
vlen - 2 =3D 296
Consequently, this branch would return -EBADMSG (-74).

I verified the exact Fedora source package,
kernel-7.3.8-300.fc45.src.rpm, including its Fedora RPM signature and
payload digests. The source was extracted and the applicable Red Hat
patch applied in a separate working directory.

The patch does not modify x509_cert_parser.c. The same SKID length
check is also present in upstream Linux v7.3.

Additional observations

A userspace model of the relevant branch produced the following results:

SKID lengths 1=E2=80=93127: correct extraction.

SKID length 128: incorrectly shifted extraction of 129 bytes.

SKID lengths 129=E2=80=934096: -EBADMSG.

RFC 5280, section 4.2.1.2, defines SubjectKeyIdentifier as a
KeyIdentifier, which is an OCTET STRING without an explicit size
bound.

Although the Lenovo certificate's full-SPKI identifier is unusual, its
SKID length and DER length encoding do not appear to violate a
mandatory SKID requirement.

Limitations

The above is a source-based evaluation using the actual certificate
bytes, supported by a userspace model.

I have not yet reproduced the result using the complete, unmodified
kernel parser in an isolated test kernel, nor traced the exact
internal return point during boot.

Overall certificate profile and issuer-chain conformance have not been
established. An independent comparison with the official upstream
v7.3.8 source is also pending.

No security impact has been established.

Question

Could you confirm whether the short-form length assumption in the SKID
branch is intentional, or whether the parser should decode and
validate the inner OCTET STRING's DER length before extracting the
identifier?

I can provide the certificate, source-verification documentation and
userspace reproduction material if useful, subject to review before
public disclosure.

The investigation was conducted with assistance from OpenAI ChatGPT and Cod=
ex.

References:

https://www.rfc-editor.org/rfc/rfc5280#section-4.2.1.2

https://www.itu.int/rec/T-REC-X.690-202102-I/en

https://raw.githubusercontent.com/torvalds/linux/v7.3/crypto/asymmetric_key=
s/x509_cert_parser.c

Thank you for your time and consideration.

Kind regards,
=C3=98rjan K. Albriktsen
