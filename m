Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798633867;
	b=ftLXnhlhVC5V59Kp9PwuBcvnXUNvOisyg5PplFieh4vOYs1k6nwAmJIUOe7FnFwhzg+J
	 ToCwFngkxr6c1NCvoBxcJIZgcRrKq1UQgCbrhBxv32FtNGPnPfubq56+7HNpAVpV+mOSY
	 P3G8XYOB0ET4wsn7H2+0ysEIAM6oQq2NfxOA6oMJCDfIXv/WNQP9PNG5OdKCSJfwvoqvT
	 iA6UJyRBaI3azndDOKivkmcWmHDTF45eWGmFQhZvSJ9lEdJyT+IT9/Q3BVn4Bwmcf6KP+
	 6RCOYR67LB9Zw8/pWi44uWw3pMwm2GneVasDdSnjVppD2zX5XHsUpBYQAI3kt8tVnww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633867;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i6qSslikwpYDQiJTomeqnZbVfPJ7yRxBuYG+L2/E58w=;
	b=yX7CfiAKP7RVIdrKIlR2+B3hBhcO2eELr1avxCJfW8gQ8Dt+kULTwUUhtfOvDMpvwgpw
	 gjMjaF5CwYXop3FDLRB9D3eW+zqBse/7MbK3af/TRAfL+djgq/F2FehRnfChCgOXZsLTm
	 Z3b9oTTxrTZkJahxKj9pD3S52w6EGWT4jrsYtB6vrwZQ5B+Bn5apMD52q+08bbbZ9o0W1
	 Xcf+A35uBj6d1f6zLuKxzitxzyykB3P2AiNXdIUNIYUsZhZmOQpFW6EcMQmjAPcW91i1N
	 IAWloS6yR+CXjjEWV/TThuIUIcNtpNn8NHcBmdiGMNcog1Rj3ZP8E7MUXtW+7fpCwNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h605CNPz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD813606A31F;
	Wed, 30 Dec 2026 12:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h605CNPz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798633867;
	b=Su3lu+/FdsCwWtxmA0tdxZ0hAIiFfmeNr/0cAiZaf1AxANAOWTmw0s7qJWNb+yjqOdZF
	 HmxsJoz0RTLvHsJlUKSTh4bNO7FMxIiGlv6EulYcnaEWkzBK3WMsSAAMM/J6nOFNuX+IF
	 dRDQrCzGqKT8H+WZfsMYoaOUstJdtfklsz19Y52xI3ADpYGMscxeXU//YPtdUnmcqG4pf
	 E1v0NFg7PPkk0LnFCdarGEtj53aeUaFIa8DMzAUPvk4xwwqBYzex+PLcg1t6Rga9yRxGs
	 g0nTWW3jnsfKwazY1q0FXYQUKFohNPx3SE5XTeDzqP5gJZMwKA/CpuvQ7qu3fHPprpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798633867;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i6qSslikwpYDQiJTomeqnZbVfPJ7yRxBuYG+L2/E58w=;
	b=EIzJZg2SWbePdD3VJiptADHSGajUjDDibIhVq96hY3wFlxAsrtp1Db55NG3Z3C/T2hvB
	 RxyxRTi18PIWcLsybZkIF9WggI3254e/Q2wxhyElHMoABpj0370kKDPYfwxTwr+hf623k
	 QXvD7WZxiW12rT1hNNjg/eRRNOJ7T4aHmi/u7DsLgRYHMOLkMT/BtcSuRDxT67RJDbwFu
	 i3HPcWjuP7t8lyuZujQoiHbDqHP7JdJP3P9Mp/7766WdojL/RVaAjabMgvErEPyGda4iC
	 iNu9z6XMmbyNZgWlBuf6whbcW8cDSY9lKReaR7/Mo+wRcMutBK5VcLUlIXfZukeXTQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E1B51F000DA;
	Wed, 30 Dec 2026 12:31:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798633867;
	bh=i6qSslikwpYDQiJTomeqnZbVfPJ7yRxBuYG+L2/E58w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=h605CNPziRDzEZyd2gw2DkozQLDnvCjUe6/Xl/HCy2pHSd/FLKaJEN6xM8vgawO0t
	 UFDpBT9gz46fA8nfIJyi5Y2cBIiLYKw2aRrzUTrtAcGOyzI7+lmKBpGuMNl0QYf9Pq
	 pI93dL5LZwHQ5D/lITEQvd8ykmuVeQAfybShCGGfEjZmYMRKDhvh2V421GXyU50ZIS
	 yIJ5DBnF3qjqNlK7YRdegeCG+lYFHgJkwX95iqZFHULUDAgRa3MUPOa/h6blLiKSmA
	 fAcM8GClDKlf1T7LnGOTR4Vow1p+FzJXtlwB/zHHkZaOqTe7jTv11Vce2iNEIWjMDJ
	 dZP+81XEGFUxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 868D458AE7;
	Wed, 30 Dec 2026 12:31:06 +0000 (UTC)
From: Sirius Crimson via B4 Relay <devnull+crimson1984.foxmail.com@kernel.org>
Date: Wed, 30 Dec 2026 20:30:53 +0800
Subject: [PATCH] soc: qcom: ice: unwind clocks and propagate self-test
 failures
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
Message-Id: <20261230-qcom-ice-resume-fixes-v1-1-b0fc39959c10@foxmail.com>
X-B4-Tracking: v=1; b=H4sIAHz5NGsC/x3LSwqEMBBF0a1IjS3Q9E/cijgI5Ut3DeInhSIE9
 97B4eFyMxmSwqivMiUcarrMBW1dkfz8/AXrVEyuce/WPRreZImsAk6wPYKDnjCGFwm+ez0/wVN
 514Q7lHUYr+sPNsIV12cAAAA=
X-Change-ID: 20261230-qcom-ice-resume-fixes-eaccfa8547fa
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sirius Crimson <crimson1984@foxmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798633863; l=4519;
 i=crimson1984@foxmail.com; s=20261230; h=from:subject:message-id;
 bh=+qwg/4CDufbx1U/gUmvJPc+DjKrYwbcy5kCS36iuNts=;
 b=wpOE/bufMnzxxcCOsIS2Mp0Yzjb/847k1eQ0GHrjucru0U15KWgtt5iIuFcb/JsjOFH+GPoLm
 C/e27cTmhhlAwjql11d/1xY8FY38Kj+otykVmdtiB5XOvHruurB9JvS
X-Developer-Key: i=crimson1984@foxmail.com; a=ed25519;
 pk=Vh5nVWrfRy/LcI5rN1cHSVP6EOgYk0snlrCyp5JKRIo=
X-Endpoint-Received: by B4 Relay for crimson1984@foxmail.com/20261230 with
 auth_id=2052
X-Original-From: Sirius Crimson <crimson1984@foxmail.com>
Reply-To: crimson1984@foxmail.com
Content-Transfer-Encoding: 7bit

From: Sirius Crimson <crimson1984@foxmail.com>

qcom_ice_wait_bist_status() and qcom_ice_resume() currently leave ICE
clocks enabled, keep hwkm_init_complete set, and report success when
clock enabling or HWKM built-in self-test (BIST) fails:

- Clear ice->hwkm_init_complete at the start of qcom_ice_hwkm_init()
  and on any error in qcom_ice_wait_bist_status(), setting it to true
  only after BIST polling and HWKM status checks succeed. This avoids
  leaving HWKM marked ready on a BIST timeout or status mismatch in
  both qcom_ice_enable() and qcom_ice_resume().
- Return -EIO from qcom_ice_wait_bist_status() when HWKM status bits
  do not match instead of silently returning 0, so callers observe the
  failure and cannot treat an uninitialized HWKM as ready. Update the
  stale comments to match this behavior.
- In qcom_ice_resume(), disable and unprepare ice->core_clk when
  enabling ice->iface_clk fails instead of leaking the core clock.
- In qcom_ice_resume(), call qcom_ice_suspend(ice) if
  qcom_ice_wait_bist_status() fails so both clocks are unwound.

Codex was used to assist with drafting the patch and commit message;
the changes were reviewed and verified by the author.

Signed-off-by: Sirius Crimson <crimson1984@foxmail.com>
---
 drivers/soc/qcom/ice.c | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index e256595b9826f3effa0ec7e85980d01d10079a20..ca41e444885c241a5bbb0a28d74633865dcc7e70 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -219,13 +219,10 @@ static void qcom_ice_optimization_enable(struct qcom_ice *ice)
  * Wait until the ICE BIST (built-in self-test) has completed.
  *
  * This may be necessary before ICE can be used.
- * Note that we don't really care whether the BIST passed or failed;
- * we really just want to make sure that it isn't still running. This is
- * because (a) the BIST is a FIPS compliance thing that never fails in
- * practice, (b) ICE is documented to reject crypto requests if the BIST
- * fails, so we needn't do it in software too, and (c) properly testing
- * storage encryption requires testing the full storage stack anyway,
- * and not relying on hardware-level self-tests.
+ * In legacy mode we only need to wait until the BIST is no longer running.
+ * In HWKM mode, also verify the HWKM BIST and boot status bits and leave
+ * hwkm_init_complete cleared on any timeout or status mismatch so wrapped
+ * key programming cannot proceed on an uninitialized HWKM.
  */
 static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 {
@@ -237,6 +234,7 @@ static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 				 50, 5000);
 	if (err) {
 		dev_err(ice->dev, "Timed out waiting for ICE self-test to complete\n");
+		ice->hwkm_init_complete = false;
 		return err;
 	}
 
@@ -248,11 +246,13 @@ static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 	     QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
 	     QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version))) {
 		dev_err(ice->dev, "HWKM self-test error!\n");
-		/*
-		 * Too late to revoke use_hwkm here, as it was already
-		 * propagated up the stack into the crypto capabilities.
-		 */
+		ice->hwkm_init_complete = false;
+		return -EIO;
 	}
+
+	if (ice->use_hwkm)
+		ice->hwkm_init_complete = true;
+
 	return 0;
 }
 
@@ -260,6 +260,7 @@ static void qcom_ice_hwkm_init(struct qcom_ice *ice)
 {
 	u32 regval;
 
+	ice->hwkm_init_complete = false;
 	if (!ice->use_hwkm)
 		return;
 
@@ -298,7 +299,6 @@ static void qcom_ice_hwkm_init(struct qcom_ice *ice)
 	/* Clear the HWKM response FIFO. */
 	qcom_ice_writel(ice, QCOM_ICE_HWKM_RSP_FIFO_CLEAR_VAL,
 			QCOM_ICE_REG_HWKM_BANK0_BANKN_IRQ_STATUS);
-	ice->hwkm_init_complete = true;
 }
 
 int qcom_ice_enable(struct qcom_ice *ice)
@@ -324,10 +324,15 @@ int qcom_ice_resume(struct qcom_ice *ice)
 	err = clk_prepare_enable(ice->iface_clk);
 	if (err) {
 		dev_err(dev, "Failed to enable iface clock: %d\n", err);
+		clk_disable_unprepare(ice->core_clk);
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);
-	return qcom_ice_wait_bist_status(ice);
+	err = qcom_ice_wait_bist_status(ice);
+	if (err)
+		qcom_ice_suspend(ice);
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_resume);
 

---
base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
change-id: 20261230-qcom-ice-resume-fixes-eaccfa8547fa

Best regards,
-- 
Sirius Crimson <crimson1984@foxmail.com>


