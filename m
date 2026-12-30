Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798659406;
	b=jq3QzXvNj4ot5CBZzIOKOb7AQHgCTNfjIZB0P3Z33iEwLBsp5nyu/sI2nAsRfVl1Z7j6
	 jOhDPVYjJTQ/geFhFs8SAEKpYRLTZ2m+u+R+pGxVSN1qqnsuR6jTe5+I/TwIxvz2t6nea
	 +9T0BpOLdgl4dI0Ut2RYShWz7iitOfc7luFB8/aHXvxQxFiez6H2scJWXOXWKo2z7bVqS
	 Mr0Ja681EWb/gKXXTKXlc1t4Gq7tFNqRixLP3xJX76mYYF4AXaCLf80MuseEEmLJGZW4b
	 MbPKJhmSXpW24XnsR/FN/zmBLrbUjPBcDnb37KjY1j4NxWTRR0IqrvgmElaNPVuwOPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659406;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KHLeu7ljC1HUyUrMBS1C1q70CS1KKh0WmriSnOnm7CY=;
	b=qDfvgrudVowvCZpCJfoY4Uwk2XvvrkE2LKjvQJfxMa8JwlADpfVQ6ZknxhVhgBMD0P+j
	 73TehGf9dD1S25BwIYo07PuilzY7NxB2EaclaBoyl4EG4vVf5Ti8UlY2EfWz6twTHRd/H
	 cFTYzBe+Ar0aRsRa3UKZ2bqIVvi3nWiFyH3DWcG/qm2ldazd0Tw+FHX0eTLWO5elWZOSR
	 tGsc+MWjSNf/3BMcohY9Ya1ZgdkKnxWcOVEFAnsOpXcGd9QPGtxY40ujC56Mx4vQEJxCo
	 2ip2BF13lPDPesi7wroDzRh1+Wt/xFT0+T4vlT7fA92lNnWDTdbE21JAp+RsA//rIfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6Nlp6T6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE1B606A689;
	Wed, 30 Dec 2026 19:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6Nlp6T6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798659406;
	b=cRGveUDivsmU91lCQ1+NI8RjTxyowJANuJSAs/YJ3d99G42uVJ0j+KnAJ4nlt/+hJIRj
	 zUb9lmuiOWvBgS89/EcOJJVbT2m/P8oT0bqLHV52XjBo/gy6LasbEefJweaCr+n7/goEh
	 a8NbaSml9wyUDZpZltiFbRB4b2MO+DGKEDjP+Np5PDpHVYjOrxrxvMJEVty5ECr/vneOc
	 pP6/AkIwGANISqxJC04W9oDBd6giXh7D6Zn1X6H8myKCoc0irSQCURtZgbRZCF440wvdC
	 M6eKv2VRYHRjDlSFLOnnZMYSVNYXnN0FjfBCWUsRudLzOeuap/eiReY51jpQtWH3N0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798659406;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KHLeu7ljC1HUyUrMBS1C1q70CS1KKh0WmriSnOnm7CY=;
	b=QMblWGbUJrsKO/UZKOo+w+kFlo/XHK78jhMITyermuv+jGZCjj8ie9hFig4O+MA5g/VR
	 Uv3qnQKfczaPPKlbYNCZ7gqT+SKygRd4Hqrm4gAJVdv5CXWxFfAR13QpFZNozFPospi/R
	 1kW/na7kfF9RxsQ7xVB6SeOVLEEB1qMeH06IuqTDiVfytqSO0WubJkr8LVYLeCVuKcTOw
	 NTsRC4UuVUn7nZtswZcMURBPFxr4luLTh0BY9nrCWxxiIGDOjkmboqRUDzNxqUMSYrMgZ
	 omCyNzUCsX1P0Z0DffPfLSDlERQ29qwXlsBemJIRa/kMD/Svt7vWggrHCmTvsJ9aajg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 52B521F000DB;
	Wed, 30 Dec 2026 19:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659405;
	bh=KHLeu7ljC1HUyUrMBS1C1q70CS1KKh0WmriSnOnm7CY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=X6Nlp6T6CLqP2X3rxzc+eZcN1EGTfCW2fIl8co3pemMuDV/Yz1JcLk2GmxpztO9mt
	 n3jSmsCmlFAwXpk94ghzNxwL9iKI8t19tmvL13LBN3FFv3r6K2ccDi3YNs16lhTdq3
	 Ypnhe+Wp2BMBkXo2mmOqfC0guCVJaJOi9gaeGQq7lZTXZxUFYATrkX9qIlQRGbl7c/
	 lp3NAcZRs3nf1Ud6AsmfwoVmHkCrEW0FseEAkPAGLYeP8AAaJt67azc9XdSMAh3cfY
	 5gbDqflpo2+jfsuP0kq7qhwsQxtsxBCpwIjebhuyiYYGgWJ85+qMXv2QHWBAiD1E/w
	 jcxWFkCM3BqFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A243658C35;
	Wed, 30 Dec 2026 19:36:43 +0000 (UTC)
From: John Vrachnis via B4 Relay <devnull+john.al.vra.gmail.com@kernel.org>
Subject: [PATCH RFC v2 0/2] crypto: asymmetric_keys/x509 - Accept certs
 that use the obsolete AKID (2.5.29.1)
Date: Wed, 30 Dec 2026 21:36:42 +0200
Message-Id: <20261230-x509-obsolete-akid-v2-0-1e260b99a89f@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23NQQqDMBBA0auEWTtlkjairgqFHqDb4kLjVIeqK
 YmIRbx7IeuuP7y/Q+QgHKFSOwReJYqfoVImU+CGZu4ZpYNKgSGTa20uuFkq0bfRj7wwNm/p0BF
 1mpy2hTlDpuAT+CVbQp/wuN+gzhQMEhcfvmm06pSSaaj8Z64aCS0VTNpaMm1+7adGxpPzE9THc
 fwAepNZkbkAAAA=
X-Change-ID: 20261124-x509-obsolete-akid-c00d10c15823
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
 Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-kernel@vger.kernel.org, John Vrachnis <john.al.vra@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798659402; l=13357;
 i=john.al.vra@gmail.com; s=20261124; h=from:subject:message-id;
 bh=cT5IKJE+om2XioIx76SkKIvnXB2O0gC5/84eIEETcrk=;
 b=1CrBiGY572LEAoQDsEfr13KIla/8FWGejKmBgqhHy5RNb45JO8Wgtxxw7MBedk9FiXz0zfKkg
 W/x8b6IfsN+DjdkNNf1FbYT6ZD4wWjkS2APkwzM6gC6RGT6ThSOXn+m
X-Developer-Key: i=john.al.vra@gmail.com; a=ed25519;
 pk=dsOoK9BfFDyY0QBd5ot7lbyvsclTm7pCUIO6KCzcalc=
X-Endpoint-Received: by B4 Relay for john.al.vra@gmail.com/20261124 with
 auth_id=1629
X-Original-From: John Vrachnis <john.al.vra@gmail.com>
Reply-To: john.al.vra@gmail.com

On a Gigabyte X670 AORUS ELITE AX (BIOS F42f), every boot logs, twice:

  integrity: Loading X.509 certificate: UEFI:db
  integrity: Problem loading X.509 certificate -22
  integrity: Error adding keys to platform keyring UEFI:db

Users of other Gigabyte boards on other distributions report the same
pair of errors.  The db holds seven certificates.  The five Microsoft
ones load; the two "CN=GIGABYTE" ones don't:

                 cert6                       cert7
  Subject        CN=GIGABYTE                 CN=GIGABYTE
  Issuer         CN=GIGABYTE                 CN=GIGABYTE
  Serial         34cc1b4e...                 negative (-77759bf8...)
  Validity       2022-09-30 .. 2027-09-30    2023-09-05 .. 2053-09-05
  Key / sig      RSA-2048 / 4096-bit sig     RSA-4096 / 2048-bit sig
  Extensions     basicConstraints CA:TRUE,   2.5.29.1 only
                 2.5.29.1
  SKID           none                        none
  2.5.29.35      none                        none
  2.5.29.1 [0]   6b4a8aec403b7d31...         654b668a864d76e8...
  2.5.29.1 [1]   Name CN=GIGABYTE            Name CN=GIGABYTE
  2.5.29.1 [2]   62841e21...                 7fd057df...

Both are self-issued but not self-signed: a different GIGABYTE key
signed them, and only the obsolete X.509 v2 draft authorityKeyIdentifier
extension (2.5.29.1) says which.  The parser doesn't know that OID, so
x509_check_for_self_signed() treats them as self-signed, verifies the
signature with the certificate's own key and fails.  The error is
-EINVAL; in my tests a same-size wrong key gave -EINVAL too, so the
mismatched key and signature sizes are not what causes it.  Linux needs
neither certificate to boot.  The cost is the error messages, and the
vendor's db keys are missing from the platform keyring.

Patch 1 recognises 2.5.29.1.  When there is no 2.5.29.35, the
self-signature check has failed and 2.5.29.1 names another key, it uses
the [0] keyIdentifier as auth_ids[1] and treats the certificate as not
self-signed.  Patch 2 adds KUnit cases.

Design notes:

 - x509_akid_decoder can't be reused: in 2.5.29.1, [1] holds a Name,
   not GeneralNames.  I tried it: cert6 and cert7 then fail with
   -EBADMSG instead of -EINVAL.  Patch 1 takes only [0] and parses it by
   hand, as x509_process_extension() already does for SKID, keyUsage
   and basicConstraints.

 - 2.5.29.1 is only looked at after the main decode, if no 2.5.29.35
   was seen.  So 2.5.29.35 wins whichever order the extensions come in.

 - 2.5.29.1 is only used once the self-signature check has failed, so
   the only certificates treated differently are ones that are rejected
   today.  That is narrower than v1, which filled auth_ids[1] whenever
   the extension was there.  find_asymmetric_key() doesn't fall back to
   the Issuer name (auth_ids[2]) once auth_ids[1] is set, so in v1 two
   kinds of certificate that load today stopped loading into a
   restricted keyring when the trusted key has no SKID:

     . Issuer != Subject, with 2.5.29.1 (found by Sashiko);
     . self-signed, with 2.5.29.1 and no SKID, whose own key is
       already trusted.

   Both now load again, and both are in the tests.

 - A malformed 2.5.29.1, or one without [0], is ignored as it is today.
   After [0], only [1] and/or [2] may follow, in that order.

 - [1] and [2] are not used to find the signer.  They are only compared
   with the certificate's own issuer and serial number.  An extension
   that names the certificate itself, that way or by its own SKID, is
   ignored, so a damaged self-signed certificate is still rejected.

Does this make anything less strict?  For parsing, yes, in one narrow
case: a self-issued certificate that its own key didn't sign, and whose
2.5.29.1 names another key, now parses.  The same certificate with a
2.5.29.35 AKID already does today, and so does any certificate with
Issuer != Subject, in both cases without a signature check.  No
certificate that loads today is treated differently.  Where trust is
decided:

 - restrict_link_by_signature() (builtin, secondary and key_or_keyring
   restrictions) finds the signer in the trust keyring by auth_ids and
   calls verify_signature().  An auth_ids[1] from 2.5.29.1 only lets
   the signer be found; the signature must still verify.

 - pkcs7_validate_trust_one() also ends in verify_signature() against a
   trusted key.

 - restrict_link_by_ca() (.machine) checks no signatures, and .platform
   has no restriction.  Both can now get a certificate of this kind from
   the MOK list or the db, as they can with 2.5.29.35.  That is what
   makes the two GIGABYTE certificates load.

 - If a certificate with a bad self-signature has no SKID, and its
   2.5.29.1 has only [0], nothing shows whether it names itself.  It is
   taken to be signed by another key.  With 2.5.29.35 the same happens
   today.

Testing, on cryptodev-2.6 b4ad2021a7c1 with and without the series, x86_64
in virtme-ng unless noted.

Certificates: 47 generated with python3-cryptography, plus the board's
Microsoft PCA 2011 and its two GIGABYTE ones, loaded with "keyctl padd
asymmetric" into an unrestricted keyring, one restricted with
key_or_keyring:<test CA>, and one restricted with builtin_trusted.

  case                                             before    after
  ---------------------------------------------------------------------
  self-issued, other key, no AKID                  rejected  rejected
  + 2.5.29.1 naming the signer                     rejected  loads
  + 2.5.29.35 naming the signer                    loads     loads
  self-signed, with and without 2.5.29.1           loads     loads
  self-signed + malformed 2.5.29.1                 loads     loads
  bad self-signature, 2.5.29.1 names itself        rejected  rejected
  bad self-signature, no SKID, 2.5.29.1 has only
    [0], or names another issuer or serial         rejected  loads
  both AKIDs, 2.5.29.35 names the signer           loads     loads
  both AKIDs, 2.5.29.35 names itself, bad sig      rejected  rejected
  restricted: 2.5.29.1 cert signed by trusted CA   rejected  loads
  restricted: 2.5.29.1 names CA, forged sig        rejected  rejected
  restricted: 2.5.29.1 names unknown key           rejected  rejected
  restricted: Issuer != Subject, 2.5.29.1, trusted
    signer has no SKID (rejected by v1)            loads     loads
  restricted: self-signed, 2.5.29.1, no SKID, its
    key already trusted (rejected by v1)           loads     loads
  Microsoft PCA 2011                               loads     loads
  GIGABYTE (both)                                  rejected  loads

Fuzzing: 1500 certificates with a random 2.5.29.1 value (well formed,
non-minimal and long lengths, truncated, wrong tags, empty or oversized
keyIdentifier, trailing bytes, junk).  A Python copy of the parsing rules
predicts each result, and all matched.  Of these and the three real
certificates, 201 went from rejected to loaded and none the other way.
No KASAN, UBSAN, lockdep, DEBUG_PAGEALLOC or DEBUG_OBJECTS reports, and
no kmemleak reports.

KUnit x509_parser: 45/45 with KASAN and UBSAN, 45/45 on i386, 32-bit ARM
and big-endian s390 (the last two with clang) under QEMU, and with the
parser and test as modules.  Without SHA256, RSA or ECDSA the cases that
need them are skipped.

Mutation testing of the new parser code: the KUnit cases catch 34 of 39
mutants.  Three of the other five weaken a length check in ways that
make no difference, as the byte after the extension is always the 0x30
of the next SEQUENCE.  One drops -EINVAL from the list of errors, which
the GIGABYTE certificates cover, and one accepts any error there, which
would need a failure such as -ENOMEM to show.

Boot path: QEMU with OVMF in Setup Mode, with db set to a byte-for-byte
dump of the board's.  With the series, all seven certificates end up in
.platform and the errors are gone.

Trusted keyrings, module signing and PKCS#7: a kernel with a test CA in
CONFIG_SYSTEM_TRUSTED_KEYS, booted with module.sig_enforce=1.  The
intermediates are self-issued with the CA's name but their own key, like
the GIGABYTE ones.  For each: a PKCS#7 message signed by a leaf below it
(pkcs7_test), adding it to .secondary_trusted_keys, and a module signed
with its key:

  intermediate                  PKCS#7 chain   secondary add   module
                                before/after   before/after    before/after
  2.5.29.1 -> CA, signed by CA  rej / ok       rej / ok        rej / ok
  2.5.29.1 -> CA, forged        rej / rej      rej / rej       rej / rej
  no AKID, signed by CA         rej / rej      rej / rej       rej / rej
  2.5.29.35 -> CA (control)     ok  / ok       ok  / ok        ok  / ok

An unsigned module was refused in every run.

checkpatch --strict: clean apart from one CamelCase CHECK, which follows
the existing OID_* naming.  sparse, smatch and coccicheck: nothing new.
W=1 builds have no warnings in these files with clang for x86_64, arm64,
s390 and big-endian ppc64, and with gcc for i386; allnoconfig builds.

Not tested: a real machine with this firmware (no test kernel was
installed on it), .machine with enrolled MOKs, and anything but the KUnit
cases on other architectures.

Other X.509 code doesn't take 2.5.29.1 either: OpenSSL 3 treats the
2.5.29.1 intermediate above as a self-signed root ("self-signed
certificate in certificate chain"), and chains the 2.5.29.35 one.

Prior art: Lee, Chun-Yi's "X.509: Add messages for obsolete OIDs" in
2019 [1][2], for Acer db certificates that failed with -EBADMSG and used
both 2.5.29.1 and the obsolete sha1WithRSASignature OID.  It went the
other way: it logged a message and returned -ENOPKG for 2.5.29.1 (which
it called subjectKeyIdentifier), so such certificates would always be
rejected.  Mimi Zohar gave a Reviewed-by; there was no further reply
after a ping in July 2019, and it was not merged.  I found no code
handling 2.5.29.1 in the current tree.

[1] https://lore.kernel.org/all/20190322062738.19852-1-jlee@suse.com/
[2] https://lore.kernel.org/all/20190502041202.30753-1-jlee@suse.com/

There is no Fixes: tag.  2.5.29.1 has never been supported, so no
single commit introduced this.

Questions for the maintainers:

 1. Do you want this at all?  Or should certificates that only use the
    obsolete OID stay rejected, with the fix left to firmware vendors?
    The X.509 v2 draft extension was superseded long ago, but such
    certificates seem to be shipping in current firmware.

 2. If you want it: is taking only [0] enough?  [1] + [2] could also
    fill auth_ids[0], at the cost of more parsing code.

 3. Should it go to stable, given that the effect is only log noise and
    missing platform keys?

AI disclosure: this series was written with the help of an AI coding
assistant (Claude Code).  I gave it my root-cause analysis and the facts
about the certificates, and asked it to write a generator for test
certificates and a keyctl runner, find the tree and maintainers,
implement the smallest fix, test it under virtme-ng before and after,
run checkpatch/sparse/smatch, and draft this letter.  It wrote the code,
tests and text, and found the second regression in v1.  I also ran
Sashiko locally on v2.  The test scripts are available on request.

---
Changes in v2:
- Only use 2.5.29.1 after the self-signature check has failed, and only
  if it names another key.  v1 used it for every certificate that has
  it, and so broke two kinds that load today, when the trusted signer
  has no SKID: Issuer != Subject (reported by Sashiko), and self-signed
  with no SKID.  Both were confirmed with test certificates in a keyring
  restricted with key_or_keyring.
- Check that only well-formed [1] and/or [2] follow [0], in order;
  require minimal DER lengths; allow a long-form keyIdentifier length;
  use SEQ_TAG_KEYID.
- Tests: skip the cases that need a signature check if the algorithms
  for it are not available; check that an ignored 2.5.29.1 fails exactly
  like no AKID; add a table of 34 encodings, an Issuer != Subject case,
  a real self-signed certificate, and cases with a subjectKeyIdentifier
  and with a bad self-signature; build test certificates in heap
  buffers; don't leak or read past the key ID when an expectation fails;
  declare __free() variables where they are set.
- Mention the new cases in the Kconfig help of the KUnit test.
- Rebase on cryptodev-2.6 b4ad2021a7c1.
- Link to v1: https://lore.kernel.org/r/20261209-x509-obsolete-akid-v1-0-508e015502b6@gmail.com

---
John Vrachnis (2):
      crypto: asymmetric_keys/x509 - Use the obsolete authorityKeyIdentifier
      crypto: asymmetric_keys/x509 - Test the obsolete authorityKeyIdentifier

 crypto/asymmetric_keys/Kconfig            |   4 +-
 crypto/asymmetric_keys/x509_cert_parser.c | 142 ++++++-
 crypto/asymmetric_keys/x509_parser_test.c | 620 +++++++++++++++++++++++++++++-
 include/linux/oid_registry.h              |   1 +
 4 files changed, 753 insertions(+), 14 deletions(-)
---
base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
change-id: 20261124-x509-obsolete-akid-c00d10c15823

Best regards,
-- 
John Vrachnis <john.al.vra@gmail.com>


