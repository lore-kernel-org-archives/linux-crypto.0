Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937461;
	b=phgdQ68ljfmR0/1ncaNtrs9RDivjBLlYR9noXgtDdsu6FEBDPJQv5RYvlH6dq04fJIbc
	 mJajkdloHlITWolQcvbj6tuuNoH63MZcotz8ITdPAwUGGtEp5ynqxFT0XMgXxLjxEAD4f
	 2F/HDA4Yzj6hxWbKnqE13XbQbMHlYeKW6onzbAbcV/zkCcr0f2GYG25wByUKkvvlMsI6a
	 xdEICAFMyyt8IN9E3UPCgQMKsb0Ba3mDkZjgOs1eNIwwEoSJzmI+kgMN1dRcjr25IS6he
	 hdU2Btc3YG91qy3ODN6GexS6xKEntLTlqiezZ/IowXDBnB+qJT1ea+hxr3VlIYMsqFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937461;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OzUnRs+cg4uS5Kf1Q+ORMNmWFV1ELT+uEGO1pzLJDDw=;
	b=hbZG42M/VdUNCRREwkjDUdEkqudp0VvQGWd0U+HAW7m7VwihL7ABG5Qf30sw1Yh6QGtr
	 bQzwwFnCvW8U44psifCzEr75Ku23n48nJ3VKiSqebCkBxilAK3AGtmAoD5eIRIAtKkACr
	 jj2UdpXRhHaM9dnmrG/E77QRvYJHRrV40/Jz+kHW7thnemn2LhOJlDKI356C/g6TBmHAC
	 ivLDrAv8PMF1ZwDQY1fsv5IH1VPBBXM/mM4c9qj4Ag/aqTZTzXJB8xw4ddh9SKgOucSRI
	 wNBZI/CuL59v8TczsmXSGH0pYL2xkQDAPbOG4J+Muhczxe+0qbLDO1lL34XfcNcxFww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qxc85CVR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407F9606A31C
	for <linux-crypto@vger.kernel.org>; Sun, 29 Nov 2026 07:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qxc85CVR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937460;
	b=PLOI5C8DYlNogEHc488PiOrIyLzbn3gHs8dSr6SwrWPPx0zcMpJGrXf5FjlcrCUkVFhM
	 0Ud52Bl/r3ely1rVcr9cmSLjtJ5bP/h0F/61rvAUQ0Jsn/tMUz5RF60qABmCwah7hjo59
	 LWRokkoaeq6L0Htkwz7Jsl5nzd+J8G4k9ds+giKePXA52AHFm61lYdC/3Z4GbqjcZkEpY
	 e4er9TAU3C4UpnH3ShrqrIIqBZ36h8ihIL4zpB+UtlCLRIJpCOjA5f09tatAs6u0LpcIX
	 uVH0NmVDdUb2JDfm7qxLwAztsANI4BAMz+syPb1PHpIYBOw6w2cAqQ2OBzFqiaU4vtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937460;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OzUnRs+cg4uS5Kf1Q+ORMNmWFV1ELT+uEGO1pzLJDDw=;
	b=eWO0MwCX0WDhp8minNv3O77BfLnySt7d0290u8p3GxnzLbHmmOv2K5MrNcAEor50Ov5Y
	 LSTbhSFp/4TvWAvmR/3B1TkVlvI6jaa0YfrZe+DqOdaZJfr+xi8/mDTLYSaMRY+G1Xo26
	 DapMf42LyfSBsxAEtYqfocvmtCLkWqoyz16Qo5C2cUVwzGb5xY9rh1lZYXtHdu8xiEwRo
	 zIJn8VkWota2yt6H99Gl7kwmDuSbLKtlKormjHi7JM/wKWQlQ3oy9oGxxVDcIkliO6OCD
	 24bu5MWP7vOs9f9QKxS5rlw7+sO/3jGif2fHkqhA4P4jVm0/EnsRza39J78cKdoqhlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 973881F00899;
	Sun, 29 Nov 2026 07:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937460;
	bh=OzUnRs+cg4uS5Kf1Q+ORMNmWFV1ELT+uEGO1pzLJDDw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Qxc85CVRGgmydVPeHZJvx/lP9ryP+9HEK6tktxTIgCoRIh3A7IQqarYE+FYDn0xvV
	 G1/6MaHo7Baw6a1cEg3Fd30c2dZ7rkEvf/iB2W9Iqy1syR5OvXU29zC0F7R0T3qq1g
	 9E6HTWH3MSnD7VNpxqW0uzPwP0Np3asOyXQ6x69+adbtUh1qb8I6oOMzB3r98fjDAS
	 4BJ/fxZK+rq5eRgGGW7SiGXuCKTQSbFltDmVFNyRD8uhNxG6x0SvrpHeetbdCf+sRW
	 gUGF7tKvFP4FwIHcJLK+TmTD69ucCAEd1W68Ed5uJBHgZAhWwSvWIxP/aUpjLG0Rod
	 fmK7dNxIH9KgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2591C4E390;
	Sun, 29 Nov 2026 07:30:55 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:30:49 +0400
Subject: [PATCH] hwrng: cavium - Unregister the hwrng before unmapping the
 PF registers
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
Message-Id: <20261129-s2p-d89-v1-1-256a5d97ba5c@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXRIVKuIhatDsYC6SAScXfF8
 kv+9y4QCkwCdXJBoIOFlzlCpwl0o50HUuyjATMstcZKCa7Km0oVxhtnrMUsR4j1Gqjn83tq2t+
 yu4m67Z3DfT+uVemdawAAAA==
X-Change-ID: 20261129-s2p-d89-48d8b8aa2032
To: Olivia Mackall <olivia@selenic.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 Sunil Goutham <sgoutham@marvell.com>
Cc: linux-crypto@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937454; l=1484;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=UYwdQCpXtYxErksuBol9+gCQD4kTeq2PUsY8Wtb6Vm0=;
 b=POwALCql0IeBX746iCAo3knvYt5dfD0ZG9IZrybNVVN/VmjH8/aNlzyvvU60jv4RXen5YxmSG
 25PvMaiS297C/XGhUBJGrMF1MsLDYp979nYbzYIIFyoagskzEPYmGKM
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

cavium_rng_remove_vf() unmaps the PF register window, but the hwrng was
registered with devm_hwrng_register() and stays registered until devres
runs after remove() returns. A read from the hwrng kthread or from
/dev/hwrng in that window calls check_rng_health(), which does readq()
on the unmapped pf_regbase.

Unregister the hwrng in remove() before the PF registers are unmapped.

Fixes: 680efb33546b ("hwrng: cavium - Check health status while reading random data")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/char/hw_random/cavium-rng-vf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/char/hw_random/cavium-rng-vf.c b/drivers/char/hw_random/cavium-rng-vf.c
index 14eb74a70f89..dd4820fc5fab 100644
--- a/drivers/char/hw_random/cavium-rng-vf.c
+++ b/drivers/char/hw_random/cavium-rng-vf.c
@@ -248,6 +248,8 @@ static void cavium_rng_remove_vf(struct pci_dev *pdev)
 	struct cavium_rng *rng;
 
 	rng = pci_get_drvdata(pdev);
+	/* Stop hwrng reads before the PF registers go away. */
+	devm_hwrng_unregister(&pdev->dev, &rng->ops);
 	iounmap(rng->pf_regbase);
 }
 

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d89-48d8b8aa2032

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


